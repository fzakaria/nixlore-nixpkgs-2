From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellz: init at 1.6.0
Date: Thu, 30 Sep 2021 22:05:24 +0000
Message-ID: <139762.rc719799175@nixpkgs.nixlore.dev>
In-Reply-To: <139762.patch.b88560c0a6f9@nixpkgs.nixlore.dev>
References: <139762@nixpkgs.nixlore.dev> <139762.patch.b88560c0a6f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139762#discussion_r719799175
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/shellz/default.nix b/pkgs/tools/security/shellz/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "evilsocket";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1mhl1y0jkycyl1hgwxavxkm1f6kdx1sz3bvpmkr46sdijji06imi";
> +  };
> +
> +  vendorSha256 = "14rd9xd7s5sfmxgv5p9ka8x12xcimv5hrq7hzy0d1c3ddf50rr7n";

included in upstream makefile, see https://github.com/evilsocket/shellz/blob/v1.6.0/Makefile#L6
```suggestion
  vendorSha256 = "14rd9xd7s5sfmxgv5p9ka8x12xcimv5hrq7hzy0d1c3ddf50rr7n";
  
  ldflags = [ "-s" "-w" ];
```
