From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Sun, 27 Feb 2022 22:36:21 +0000
Message-ID: <158605.rc815501689@nixpkgs.nixlore.dev>
In-Reply-To: <158605.patch.625ba6b0faad@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.patch.625ba6b0faad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r815501689
X-GitHub-Login: Ma27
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

This is IMHO not a good example since these options were removed from the module.

We could either show how to use them with `extraConfigFiles` or remove them from the example entirely.
