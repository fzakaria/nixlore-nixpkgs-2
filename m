From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: fix build on darwin
Date: Sat, 27 Feb 2021 13:36:41 +0000
Message-ID: <114533.rc584122910@nixpkgs.nixlore.dev>
In-Reply-To: <114533.patch.a1a6da54185c@nixpkgs.nixlore.dev>
References: <114533@nixpkgs.nixlore.dev> <114533.patch.a1a6da54185c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114533#discussion_r584122910
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -98,6 +108,5 @@ in newPython.pkgs.buildPythonApplication rec {
>      description = "Decentralized and portable C/C++ package manager";
>      license = licenses.mit;
>      maintainers = with maintainers; [ HaoZeke ];
> -    platforms = platforms.linux;

Why not `platforms = platforms.unix`?
