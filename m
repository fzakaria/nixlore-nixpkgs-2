From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mhost: init at 0.3.0
Date: Mon, 04 Oct 2021 09:31:36 +0000
Message-ID: <140455.rc721195114@nixpkgs.nixlore.dev>
In-Reply-To: <140455.patch.131b5eb8c3a4@nixpkgs.nixlore.dev>
References: <140455@nixpkgs.nixlore.dev> <140455.patch.131b5eb8c3a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140455#discussion_r721195114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mhost/default.nix b/pkgs/applications/networking/mhost/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lukaspustina";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1j0378f8gj8hdcdhpj6lqlnriasmjxzri42wjj9pygzkmpd3ym86";
> +  };
> +
> +  cargoSha256 = "sha256:0gqrya0bpdd67k2sxib7f4npnrx84d9r4hjq2sg2xz4j8pmgs018";

```suggestion
  cargoSha256 = "0gqrya0bpdd67k2sxib7f4npnrx84d9r4hjq2sg2xz4j8pmgs018";
```
