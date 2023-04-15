From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook does not understand dlopen()
Date: Sat, 15 Apr 2023 18:08:17 +0000
Message-ID: <225963.c1509917471@nixpkgs.nixlore.dev>
In-Reply-To: <225963@nixpkgs.nixlore.dev>
References: <225963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225963#issuecomment-1509917471
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that we might have a second case of this issue:
- https://github.com/NixOS/nixpkgs/pull/225846#issuecomment-1509472651

Currently awaiting instructions for reproducing the failure.  If it turns out to be the same problem then that will be two instances meaning it is probably time for a general fix to `autoPatchelfHook`.
