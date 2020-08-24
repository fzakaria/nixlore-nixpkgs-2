From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Mon, 24 Aug 2020 16:51:11 +0000
Message-ID: <95903.c679244234@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-679244234
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a similar thread in `homebrew` about this https://github.com/Homebrew/brew/issues/7857 as they're gonna face similar issues with the code-signing requirement.

From what I understand; signing is done ad-hocly and needs no user interaction and thus does not pose any issues for the availability of a binary cache.  

Quoting:

> Yep I can confirm signing is all done automatically. It's not associated with any particular identity. The code signing seems to be purely for checksumming and not identity verification.
> No further action should be needed here. Anyone here updating from beta 1-3 should note however that you may need to rebuild anything already installed. Also, as always, ensure you are running the latest version of Xcode/CLT.


So it sounds like we're good?
