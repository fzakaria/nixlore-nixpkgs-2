From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste: init at 0.4.6
Date: Fri, 10 Feb 2023 23:42:54 +0000
Message-ID: <215626.rc1103386694@nixpkgs.nixlore.dev>
In-Reply-To: <215626.patch.e52c033be02d@nixpkgs.nixlore.dev>
References: <215626@nixpkgs.nixlore.dev> <215626.patch.e52c033be02d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215626#discussion_r1103386694
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librclone/default.nix b/pkgs/development/libraries/librclone/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dt $out/lib librclone${ext}
> +    install -Dt $out/include librclone.h
> +  '';
> +
> +  meta = {
> +    description = "rclone as a C library";

```suggestion
    description = "Rclone as a C library";
```
