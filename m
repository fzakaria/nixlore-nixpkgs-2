From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] master_me: init at 1.2.0
Date: Thu, 08 Jun 2023 16:20:21 +0000
Message-ID: <226373.rc1223282918@nixpkgs.nixlore.dev>
In-Reply-To: <226373.patch.060a39096f18@nixpkgs.nixlore.dev>
References: <226373@nixpkgs.nixlore.dev> <226373.patch.060a39096f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226373#discussion_r1223282918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/master_me/default.nix b/pkgs/applications/audio/master_me/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/trummerschlunk/master_me";
> +    description =
> +      "automatic mastering plugin for live streaming, podcasts and internet radio";

```suggestion
    description = "automatic mastering plugin for live streaming, podcasts and internet radio";
```
