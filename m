From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nlohmann_json: 3.9.1 -> 3.10.2 and make checkPhase work
Date: Sat, 11 Sep 2021 13:38:41 +0000
Message-ID: <137019.rc706614367@nixpkgs.nixlore.dev>
In-Reply-To: <137019@nixpkgs.nixlore.dev>
References: <137019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137019#discussion_r706614367
X-GitHub-Login: sternenseemann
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

Are you sure this is necessary? I was able to just use the plain fetch result, see <https://github.com/NixOS/nixpkgs/pull/134801/commits/c611fa4a51fcfde630b5adc594795ff4773986a3>
