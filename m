From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Tue, 11 Jul 2023 12:51:08 +0000
Message-ID: <240808.c1630771321@nixpkgs.nixlore.dev>
In-Reply-To: <240808@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#issuecomment-1630771321
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toastal I don't think much code could be shared between the two. I know darcs was an inspiration for pijul but if I recall they don't have much in common. 

I asked in pijul Zulip and currently the pijul CLI doesn't expose any way to reorder patches so possible options like `leaveDotPijul` (a'la `leaveDotGit` from `fetchgit`) wouldn't be possible for now, but it's something we can definitely keep in mind.
It may be possible in darcs, but again, there's not much overlap between the two, neither in the CLI, nor the format itself. So while one could be used as a reference for the other, they probably can't share much of the logic.
