From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: add `darwin.linux-builder` as a blocker
Date: Wed, 15 May 2024 17:19:09 +0000
Message-ID: <258473.c2113067537@nixpkgs.nixlore.dev>
In-Reply-To: <258473@nixpkgs.nixlore.dev>
References: <258473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258473#issuecomment-2113067537
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Enzime @roberth would it be reasonable to add the `aarch64-darwin` version of the `linux-builder` as well?  I came across this and the related #257686 while on `aarch64` while building `nixpkgs#master`.

Looking at your changes and the greater scope of the file, it doesn't look like I could just add `jobs.darwin.linux-builder.aarch64-darwin` in `release.nix` based on the `if supportDarwin.x86_64` expression.  If it is that simple, I'd be happy to put together a pull request.  I'm also happy to add a new ticket if that helps with bookkeeping.
