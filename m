From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zgrab2: init at 20210327-17a5257
Date: Sat, 27 Mar 2021 00:14:24 +0000
Message-ID: <117739.rc602639675@nixpkgs.nixlore.dev>
In-Reply-To: <117739.patch.4f173f616d3e@nixpkgs.nixlore.dev>
References: <117739@nixpkgs.nixlore.dev> <117739.patch.4f173f616d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117739#discussion_r602639675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/zgrab2/default.nix b/pkgs/tools/security/zgrab2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = pname;
> +    inherit rev;
> +    sha256 = "1hxk2jggj8lww97lwmks46i001p5ycnxnck8yya6d0fd3ayxvw2w";
> +  };
> +
> +  vendorSha256 = "1s0azy5b5hi5h24vs6a9f1n70l980vkid28ihqh10zq6ajmds2z3";
> +
> +  subPackages = "cmd/zgrab2";

```suggestion
  subPackages = [ "cmd/zgrab2" ];
```
