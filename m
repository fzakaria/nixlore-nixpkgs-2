From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] friture: 0.47 -> 0.48, add myself as maintainer
Date: Fri, 01 Oct 2021 17:14:58 +0000
Message-ID: <140036.rc720413333@nixpkgs.nixlore.dev>
In-Reply-To: <140036.rc719506507@nixpkgs.nixlore.dev>
References: <140036@nixpkgs.nixlore.dev> <140036.rc719506507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140036#discussion_r720413333
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/friture/unlock_constraints.patch b/pkgs/applications/audio/friture/unlock_constraints.patch
> @@ -1,34 +1,30 @@
> [...]
> -+    "pyrr>=0.10.3",
> ++    "sounddevice<=0.4.2",
> ++    "rtmixer<=0.1.3",
> ++    "docutils<=0.17.1",
> ++    "numpy>=1.21.1",
> ++    "PyQt5<=5.15.4",
> ++    "appdirs<=1.4.4",
> ++    "pyrr<=0.10.3",

I've now changed the patch into an `sed` command.
