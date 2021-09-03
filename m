From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] telescope:0.4.1 -> 0.5.1
Date: Fri, 03 Sep 2021 08:31:36 +0000
Message-ID: <136028.rc701705882@nixpkgs.nixlore.dev>
In-Reply-To: <136028.patch.8233b665c75b@nixpkgs.nixlore.dev>
References: <136028@nixpkgs.nixlore.dev> <136028.patch.8233b665c75b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136028#discussion_r701705882
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/telescope/default.nix b/pkgs/applications/networking/browsers/telescope/default.nix
> @@ -10,11 +10,11 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://github.com/omar-polo/telescope/releases/download/${version}/telescope-${version}.tar.gz";
> -    sha256 = "086zps4nslv5isfw1b5gvms7vp3fglm7x1a6ks0h0wxarzj350bl";
> +    sha256 = "1fgv7gg2lwrjcihq6mkraqm10a6a7h430ikrjpcwfcpv1gvj8ckz";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  nativeBuildInputs = [
    autoreconfHook
```
