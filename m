From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Mon, 27 Mar 2023 19:59:06 +0000
Message-ID: <215905.rc1149731946@nixpkgs.nixlore.dev>
In-Reply-To: <215905.patch.451bb2173aa3@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev> <215905.patch.451bb2173aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#discussion_r1149731946
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/firefoxpwa/default.nix b/pkgs/tools/networking/firefoxpwa/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +let
> +  version = "2.4.1";
> +  dir = "native";
> +  source = fetchFromGitHub {
> +    owner = "filips123";
> +    repo = "PWAsForFirefox";
> +    rev = "v${version}";
> +    sha256 = "sha256-AkCTfbWsAF6N1hmowK33XzI2bnBlbzML9IiGjujc8N8=";

```suggestion
    sha256 = "sha256-bGju7nCc/WQUrtI6M4+ysZge0VxDeqXz8dDszdTc9GA=";
```
