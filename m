From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Fri, 03 May 2024 07:31:15 +0000
Message-ID: <153255.rc1588838557@nixpkgs.nixlore.dev>
In-Reply-To: <153255.patch.1386ad352dc7@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev> <153255.patch.1386ad352dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#discussion_r1588838557
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mediapipe-bin/default.nix b/pkgs/development/python-modules/mediapipe-bin/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    kiwisolver
> +    matplotlib
> +    pillow
> +    protobuf
> +    absl-py
> +  ];
> +
> +  meta = with lib;{

```suggestion
  meta = with lib; {
```
