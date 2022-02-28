From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 28 Feb 2022 20:22:49 +0000
Message-ID: <158605.rc816223367@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815501689@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815501689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r816223367
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -118,6 +118,88 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
> +      # possible values.
> +      settings = {
> +        server_name = "example.com";
> +        public_baseurl = "https://example.com:8448";
> +
> +        enable_registration = false;
> +        registration_shared_secret = "xohshaeyui8jic7uutuDogahkee3aehuaf6ei3Xouz4iicie5thie6nohNahceut";
> +        macaroon_secret_key = "xoo8eder9seivukaiPh1cheikohquuw8Yooreid0The4aifahth3Ou0aiShaiz4l";

Updated in [`9fc934e` (#158605)](https://github.com/NixOS/nixpkgs/pull/158605/commits/9fc934ebd6b1ab749be9b4258ebb7a8baf8afbd3)
