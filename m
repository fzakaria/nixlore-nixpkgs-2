From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tts: 0.16.0 -> 0.17.4
Date: Sat, 23 Sep 2023 18:31:28 +0000
Message-ID: <256717.rc1335052472@nixpkgs.nixlore.dev>
In-Reply-To: <256717.patch.788cb5788eca@nixpkgs.nixlore.dev>
References: <256717@nixpkgs.nixlore.dev> <256717.patch.788cb5788eca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256717#discussion_r1335052472
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
> @@ -10,19 +10,20 @@ let
>      packageOverrides = self: super: {
>        torch = super.torch-bin;
>        torchvision = super.torchvision-bin;
> +      tensorflow = super.tensorflow-bin;

That should help.
