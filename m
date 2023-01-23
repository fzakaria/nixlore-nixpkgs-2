From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-symlinks-relative: run on all outputs
Date: Mon, 23 Jan 2023 20:12:57 +0000
Message-ID: <212286.c1400917618@nixpkgs.nixlore.dev>
In-Reply-To: <212286@nixpkgs.nixlore.dev>
References: <212286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212286#issuecomment-1400917618
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the commit, it seems like this makes symlinks in "man" relative in addition to those in "out".

@Artturin is this in response to any particular issue or RFC?  This is a reasonably small change, but it touches a lot of packages.  It would be nice to be able to confirm any particular problem is fixed and confirm whether or not this breaks anything.
