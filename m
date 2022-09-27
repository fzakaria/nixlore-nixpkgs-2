From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix metacoq builds for coq >= 8.16 in dev mode, adds 1.1 release for coq 8.16
Date: Tue, 27 Sep 2022 08:48:12 +0000
Message-ID: <192437.rc980955711@nixpkgs.nixlore.dev>
In-Reply-To: <192437.patch.fb3c48614fe7@nixpkgs.nixlore.dev>
References: <192437@nixpkgs.nixlore.dev> <192437.patch.fb3c48614fe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192437#discussion_r980955711
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/metacoq/default.nix b/pkgs/development/coq-modules/metacoq/default.nix
> @@ -21,6 +21,9 @@ let
>      "1.0-8.14".sha256 = "sha256-iRnaNeHt22JqxMNxOGPPycrO9EoCVjusR2s0GfON1y0=";
>      "1.0-8.15".sha256 = "sha256-8RUC5dHNfLJtJh+IZG4nPTAVC8ZKVh2BHedkzjwLf/k=";
>      "1.0-8.16".sha256 = "sha256-7rkCAN4PNnMgsgUiiLe2TnAliknN75s2SfjzyKCib/o=";
> +    "1.1-8.14".sha256 = "";
> +    "1.1-8.15".sha256 = "";

```suggestion
    "1.1-8.14".sha256 = "sha256-6vViCNQl6BnGgOHX3P/OLfFXN4aUfv4RbDokfz2BgQI=";
    "1.1-8.15".sha256 = "sha256-qCD3wFW4E+8vSVk4XoZ0EU4PVya0al+JorzS9nzmR/0=";
```
