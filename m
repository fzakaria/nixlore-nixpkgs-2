From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rover: init at 0.1.10
Date: Sat, 13 Nov 2021 18:48:55 +0000
Message-ID: <135778.rc748753064@nixpkgs.nixlore.dev>
In-Reply-To: <135778.patch.d27aa5d17543@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev> <135778.patch.d27aa5d17543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778#discussion_r748753064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  patches = [ ./patches/disable-dynamic-schema-fetching.patch ];
> +
> +  # Tests currently contain some impurities fetched over the network and I'm too lazy to fix that
> +  doCheck = false;
> +
> +  # Turn off features that depend on v8 which tries to download a bunch of stuff
> +  cargoBuildFlags = [ "--no-default-features" ];
> +  cargoSha256 = "1vkb7p8ably6myix4yx782g8bfklwic9lhawhlk3m7cj440p9rqy";

```suggestion
  cargoSha256 = "07pg2qhxj56h68ck8d71hfs087kzfilnssa210hfj6fri82sq2hk";
```
