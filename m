From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add new Google Cloud image for the current release
Date: Wed, 07 Apr 2021 09:01:30 +0000
Message-ID: <117021.rc608472616@nixpkgs.nixlore.dev>
In-Reply-To: <117021.rc599017823@nixpkgs.nixlore.dev>
References: <117021@nixpkgs.nixlore.dev> <117021.rc599017823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117021#discussion_r608472616
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/gce-images.nix b/nixos/modules/virtualisation/gce-images.nix
> @@ -5,5 +5,13 @@ let self = {
>    "17.03" = "gs://nixos-cloud-images/nixos-image-17.03.1082.4aab5c5798-x86_64-linux.raw.tar.gz";
>    "18.03" = "gs://nixos-cloud-images/nixos-image-18.03.132536.fdb5ba4cdf9-x86_64-linux.raw.tar.gz";
>    "18.09" = "gs://nixos-cloud-images/nixos-image-18.09.1228.a4c4cbb613c-x86_64-linux.raw.tar.gz";
> -  latest = self."18.09";
> +
> +  # This format will be handled by the upcoming NixOPS 2.0 release.
> +  # The old images based on a GS object are deprecated.

@AmineChikhaoui is [this](https://cloud.google.com/compute/docs/images/managing-access-custom-images#share-images-publicly) what you're looking for?
