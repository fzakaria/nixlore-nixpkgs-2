From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mhost: init at 0.3.0
Date: Mon, 04 Oct 2021 09:31:25 +0000
Message-ID: <140455.rc721194975@nixpkgs.nixlore.dev>
In-Reply-To: <140455.patch.131b5eb8c3a4@nixpkgs.nixlore.dev>
References: <140455@nixpkgs.nixlore.dev> <140455.patch.131b5eb8c3a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140455#discussion_r721194975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mhost/default.nix b/pkgs/applications/networking/mhost/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  CARGO_CRATE_NAME = "mhost";
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A modern take on the classic host DNS lookup utility including an easy to use and very fast Rust lookup library";
> +    homepage = "https://github.com/lukaspustina/mhost";
> +    license = [ licenses.asl20 licenses.mit ]; # dual licensed

```suggestion
    license = with licenses; [ asl20 /* or */ mit ];
```
