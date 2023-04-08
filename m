From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-meta: 1.14.2 -> 1.14.3
Date: Sat, 08 Apr 2023 12:13:31 +0000
Message-ID: <224302.rc1161105106@nixpkgs.nixlore.dev>
In-Reply-To: <224302.patch.502b08d315e6@nixpkgs.nixlore.dev>
References: <224302@nixpkgs.nixlore.dev> <224302.patch.502b08d315e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224302#discussion_r1161105106
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/clash-meta/default.nix b/pkgs/tools/networking/clash-meta/default.nix
> @@ -1,19 +1,20 @@
> [...]
>      repo = "Clash.Meta";
>      rev = "v${version}";
> -    sha256 = "sha256-sn+0TNXCK4af4zfkf09hLsFkuvkcyjhwh35kKo993FQ=";
> +    sha256 = "sha256-FGmUzv9Ae2dn6vqlAXcpM5xs1K8P4tGn5tchl7N2rqg=";
>    };
>  
> -  vendorHash = "sha256-3j+5fF57eu7JJd3rnrWYwuWDivycUkUTTzptYaK3G/Q=";
> +  vendorHash = if stdenv.isDarwin then "sha256-WYmt0eJvY/+RXoraJINNuZDH5jtbmfuVBXF1cKBI6PU=" else "sha256-D6b0U04wwDUzeIu3//E10YehohTzvyHWtK5Yzf3xrAI=";

```suggestion
  vendorHash = "sha256-D6b0U04wwDUzeIu3//E10YehohTzvyHWtK5Yzf3xrAI=";
```
