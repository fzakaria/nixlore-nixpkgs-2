From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwanalyzer: init at 1.4.3
Date: Sun, 14 Feb 2021 13:32:16 +0000
Message-ID: <109842.rc575809481@nixpkgs.nixlore.dev>
In-Reply-To: <109842.rc568219684@nixpkgs.nixlore.dev>
References: <109842@nixpkgs.nixlore.dev> <109842.rc568219684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109842#discussion_r575809481
X-GitHub-Login: fabaff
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

Yes, they are only required at runtime. I disabled the tests thus those deps are not needed for building.
