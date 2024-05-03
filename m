From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Fri, 03 May 2024 07:31:19 +0000
Message-ID: <153255.rc1588838660@nixpkgs.nixlore.dev>
In-Reply-To: <153255.patch.1386ad352dc7@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev> <153255.patch.1386ad352dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#discussion_r1588838660
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mediapipe-bin/default.nix b/pkgs/development/python-modules/mediapipe-bin/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    absl-py
> +  ];
> +
> +  meta = with lib;{
> +    homepage = "https://github.com/google/mediapipe";
> +    license = licenses.asl20;
> +    description = "MediaPipe is the simplest way for researchers and developers to build world-class ML solutions";
> +    mantainers = with mantainers;[ pasqui023 ];

```suggestion
    mantainers = with mantainers; [ pasqui023 ];
```
