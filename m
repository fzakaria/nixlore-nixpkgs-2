From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Sun, 03 Oct 2021 02:45:57 +0000
Message-ID: <139144.rc720758402@nixpkgs.nixlore.dev>
In-Reply-To: <139144.patch.fc18bab5661f@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev> <139144.patch.fc18bab5661f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#discussion_r720758402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nv-codec-headers/11_x.nix b/pkgs/development/libraries/nv-codec-headers/11_x.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "FFmpeg version of headers for NVENC";
> +    homepage = "https://ffmpeg.org/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      MP2E
> +    ];

```suggestion
    maintainers = with maintainers; [ MP2E ];
```
