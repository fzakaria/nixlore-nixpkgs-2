From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: fix build on darwin
Date: Sun, 28 Feb 2021 01:20:13 +0000
Message-ID: <114533.rc584214292@nixpkgs.nixlore.dev>
In-Reply-To: <114533.rc584122910@nixpkgs.nixlore.dev>
References: <114533@nixpkgs.nixlore.dev> <114533.rc584122910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114533#discussion_r584214292
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -98,6 +108,5 @@ in newPython.pkgs.buildPythonApplication rec {
>      description = "Decentralized and portable C/C++ package manager";
>      license = licenses.mit;
>      maintainers = with maintainers; [ HaoZeke ];
> -    platforms = platforms.linux;

The code seems to only depend on python, so I think it's safe to assume that it runs on `python`'s platforms
