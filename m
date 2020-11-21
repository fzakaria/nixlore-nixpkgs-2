From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2: init at v2.0.2
Date: Sat, 21 Nov 2020 14:54:42 +0000
Message-ID: <104484.rc528204774@nixpkgs.nixlore.dev>
In-Reply-To: <104484.patch.7c996889fbc9@nixpkgs.nixlore.dev>
References: <104484@nixpkgs.nixlore.dev> <104484.patch.7c996889fbc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104484#discussion_r528204774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  # ancestor of this more modern one.
> +  bindata = buildGoPackage {
> +    pname = "go-bindata";
> +    version = "v3.22.0";
> +    src = fetchFromGitHub {
> +      rev = "v3.22.0";
> +      owner = "kevinburke";
> +      repo = "go-bindata";

```suggestion
      owner = "kevinburke";
      repo = "go-bindata";
      rev = version;
```
