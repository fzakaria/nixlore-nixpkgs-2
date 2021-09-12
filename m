From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nlohmann_json: 3.9.1 -> 3.10.2 and make checkPhase work
Date: Sun, 12 Sep 2021 11:13:25 +0000
Message-ID: <137019.rc706820767@nixpkgs.nixlore.dev>
In-Reply-To: <137019.rc706614367@nixpkgs.nixlore.dev>
References: <137019@nixpkgs.nixlore.dev> <137019.rc706614367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137019#discussion_r706820767
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlohmann_json/test_data.nix b/pkgs/development/libraries/nlohmann_json/test_data.nix
> @@ -0,0 +1,33 @@
> +{ stdenvNoCC
> +, lib
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

I was afraid if the fetched data would not have got unpacked.
Glad to know that it works.
