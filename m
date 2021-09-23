From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] roc-toolkit: init at master
Date: Thu, 23 Sep 2021 02:06:39 +0000
Message-ID: <139054.rc714426116@nixpkgs.nixlore.dev>
In-Reply-To: <139054.patch.9cfc320df4b0@nixpkgs.nixlore.dev>
References: <139054@nixpkgs.nixlore.dev> <139054.patch.9cfc320df4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139054#discussion_r714426116
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/roc-toolkit/default.nix b/pkgs/applications/audio/roc-toolkit/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Toolkit for real-time audio streaming over the network";
> +    homepage = "https://roc-streaming.org/";
> +    license = licenses.mpl20;
> +    platforms = platforms.linux ++ platforms.darwin;
> +    maintainers = [ maintainers.iclanzan ];

```suggestion
    maintainers = with maintainers; [ iclanzan ];
```
