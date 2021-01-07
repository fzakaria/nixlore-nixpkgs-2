From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subjs: init at 1.0.1
Date: Thu, 07 Jan 2021 13:01:49 +0000
Message-ID: <108660.rc553313285@nixpkgs.nixlore.dev>
In-Reply-To: <108660.rc553282061@nixpkgs.nixlore.dev>
References: <108660@nixpkgs.nixlore.dev> <108660.rc553282061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108660#discussion_r553313285
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/subjs/default.nix b/pkgs/tools/security/subjs/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  vendorSha256 = "1y01k8pvv7y9zb15wbk068cvkx0g83484jak2dvcvghqcf5j1fr1";
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.AppVersion=${version}" ];
> +
> +  # tests require internet access and API keys
> +  doCheck = true;

There is no longer a need to disable the tests. They are passing.
