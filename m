From: "cherryblossom000" <cherryblossom000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ookla-speedtest: support darwin
Date: Sat, 28 May 2022 10:52:33 +0000
Message-ID: <175106.rc884119073@nixpkgs.nixlore.dev>
In-Reply-To: <175106.patch.88ff55ebbc1f@nixpkgs.nixlore.dev>
References: <175106@nixpkgs.nixlore.dev> <175106.patch.88ff55ebbc1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175106#discussion_r884119073
X-GitHub-Login: cherryblossom000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ookla-speedtest/default.nix b/pkgs/tools/networking/ookla-speedtest/default.nix
> @@ -4,7 +4,7 @@ let
>    pname = "ookla-speedtest";
>    version = "1.1.1";

I’m not sure whether to change this to 1.1.1.84. macOS is the only platform where the latest version is 1.1.1.84; all the versions for the other platforms are 1.1.1.
