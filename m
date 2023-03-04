From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Sat, 04 Mar 2023 10:41:59 +0000
Message-ID: <201562.c1454695426@nixpkgs.nixlore.dev>
In-Reply-To: <201562@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#issuecomment-1454695426
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think some sloppy use of terminology on my part has sent this conversation in the wrong direction.
> 
> Instead of talking about system libraries, I think I should have been talking about system packages for dependencies during compilation. At the moment I use the submoduled vendored "library" code that the project itself uses but I understand it would be preferable for us to use Nixpkgs packages instead. Unfortunately, I can't see an obvious way to swap out the submoduled source code for things in Nixpkgs?

Most often, this requires to patch the original source tree and work on upstream to allow non vendored libraries. This might beyond the scope of this PR :).

Of course, it is a bit sad to lose our tracking, but it's OK I believe. :)
