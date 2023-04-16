From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradioPackages.osmosdr: enable for gnuradio 3.10
Date: Sun, 16 Apr 2023 11:54:56 +0000
Message-ID: <226300.rc1167887271@nixpkgs.nixlore.dev>
In-Reply-To: <226300.rc1167736089@nixpkgs.nixlore.dev>
References: <226300@nixpkgs.nixlore.dev> <226300.rc1167736089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226300#discussion_r1167887271
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -143,6 +143,10 @@ let
>      };
>      gr-blocks = {
>        cmakeEnableFlag = "GR_BLOCKS";
> +      runtime = [
> +        # Required to compile wavfile blocks.
> +        libsndfile

Good idea, thanks :)
