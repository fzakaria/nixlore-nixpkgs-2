From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwanalyzer: init at 1.4.3
Date: Mon, 01 Feb 2021 23:42:59 +0000
Message-ID: <109842.rc568219684@nixpkgs.nixlore.dev>
In-Reply-To: <109842.patch.cb127b053177@nixpkgs.nixlore.dev>
References: <109842@nixpkgs.nixlore.dev> <109842.patch.cb127b053177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109842#discussion_r568219684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/fwanalyzer/default.nix b/pkgs/tools/filesystems/fwanalyzer/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "1pj6s7lzw7490488a30pzvqy2riprfnhb4nzxm6sh2nsp51xalzv";
> +  };
> +
> +  vendorSha256 = "1cjbqx75cspnkx7fgc665q920dsxnsdhqgyiawkvx0i8akczbflw";
> +
> +  subPackages = [ "cmd/${pname}" ];
> +
> +  propagatedBuildInputs = [

I am not sure if this is correct. Are they only required at runtime? Then maybe a wrapper would be a better choice.
