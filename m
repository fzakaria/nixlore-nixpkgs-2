From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Wed, 02 Oct 2024 21:30:26 +0000
Message-ID: <253713.c2389729278@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-2389729278
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the refresher part should be ready and have basic docs in https://github.com/NixOS/nixpkgs/tree/master/maintainers/scripts/bootstrap-files. It explains how to update individual targets.

I would say it's a good enough state. It's a bit scary to update all the targets in one go without much testing. Let's leave individual target updates as a manual procedure when the need arises.
