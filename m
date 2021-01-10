From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitjacker: init at 0.0.2
Date: Sun, 10 Jan 2021 15:09:18 +0000
Message-ID: <107618.rc554580640@nixpkgs.nixlore.dev>
In-Reply-To: <107618.rc553328585@nixpkgs.nixlore.dev>
References: <107618@nixpkgs.nixlore.dev> <107618.rc553328585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107618#discussion_r554580640
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gitjacker/default.nix b/pkgs/tools/security/gitjacker/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "gitjacker";
> +    rev = "v${version}";
> +    sha256 = "0fg95i2y8sj7dsvqj8mx0k5pps7d0h1i4a3lk85l8jjab4kxx8h9";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  propagatedBuildInputs = [ git ];

According to the documentation runtime dependencies of the package should be added to `propagatedBuildInputs`.
