From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fabla: init at 1.3.2
Date: Sun, 19 Sep 2021 09:55:16 +0000
Message-ID: <138505.rc711717685@nixpkgs.nixlore.dev>
In-Reply-To: <138505.patch.0d9d5d50dd82@nixpkgs.nixlore.dev>
References: <138505@nixpkgs.nixlore.dev> <138505.patch.0d9d5d50dd82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138505#discussion_r711717685
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fabla/default.nix b/pkgs/applications/audio/fabla/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ntk
> +    libXdmcp
> +    libxcb
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "http://openavproductions.com/fabla/"; 
> +    description = "Fabla is an open-source LV2 drum sampler plugin instrument.";

```suggestion
    description = "LV2 drum sampler plugin instrument";
```
