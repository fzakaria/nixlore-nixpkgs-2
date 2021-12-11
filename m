From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghdorker: init at 0.3.2
Date: Sat, 11 Dec 2021 18:48:04 +0000
Message-ID: <150277.rc767182645@nixpkgs.nixlore.dev>
In-Reply-To: <150277.patch.91f4e98e2830@nixpkgs.nixlore.dev>
References: <150277@nixpkgs.nixlore.dev> <150277.patch.91f4e98e2830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150277#discussion_r767182645
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghdorker/default.nix b/pkgs/tools/security/ghdorker/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  format = "setuptools";
> +
> +  src = python3.pkgs.fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-wF4QoXxH55SpdYgKLHf4sCwUk1rkCpSdnIX5FvFi/BU=";
> +  };
> +
> +

```suggestion
```
