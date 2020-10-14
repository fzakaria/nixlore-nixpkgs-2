From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtuner: init at 1.0
Date: Wed, 14 Oct 2020 07:45:05 +0000
Message-ID: <100405.rc504468530@nixpkgs.nixlore.dev>
In-Reply-To: <100405.patch.e37ee61a68d1@nixpkgs.nixlore.dev>
References: <100405@nixpkgs.nixlore.dev> <100405.patch.e37ee61a68d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100405#discussion_r504468530
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/xtuner/default.nix b/pkgs/applications/audio/xtuner/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/brummer10/XTuner";
> +    description = "Tuner for Jack Audio Connection Kit";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```
