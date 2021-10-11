From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Mon, 11 Oct 2021 19:22:53 +0000
Message-ID: <141264.rc726517569@nixpkgs.nixlore.dev>
In-Reply-To: <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r726517569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/libclient.nix b/pkgs/applications/networking/instant-messengers/jami/libclient.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildInputs = [
> +    qtbase
> +    jami-daemon
> +  ];
> +  propagatedBuildInputs = [
> +    qtbase
> +  ];
> +  cmakeFlags = [

```suggestion
  ];

  buildInputs = [
    jami-daemon
  ];

  propagatedBuildInputs = [
    qtbase
  ];

  cmakeFlags = [
```
we can afford some whitespace.
