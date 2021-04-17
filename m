From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ja2-stracciatella 0.16.1 -> 0.17.0
Date: Sat, 17 Apr 2021 15:34:45 +0000
Message-ID: <119604.rc615268549@nixpkgs.nixlore.dev>
In-Reply-To: <119604.rc615148971@nixpkgs.nixlore.dev>
References: <119604@nixpkgs.nixlore.dev> <119604.rc615148971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119604#discussion_r615268549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ja2-stracciatella/default.nix b/pkgs/games/ja2-stracciatella/default.nix
> @@ -1,45 +1,64 @@
> [...]
> +  stringTheory = fetchurl {
> +    url = stringTheoryUrl;
> +    sha256 = "1flq26kkvx2m1yd38ldcq2k046yqw07jahms8a6614m924bmbv41";
> +  };
> +  gtestUrl = https://github.com/google/googletest/archive/release-1.10.0.tar.gz;
> +  gtest = fetchurl {
> +    url = gtestUrl;
> +    sha256 = "1jvdf56gcvhyi9fj70gcigxva2sad6dfmnj3grxfql8mk9x1bjcx";

I think gtest is only available in unstable. That shouldn't be an issue for this PR though.
