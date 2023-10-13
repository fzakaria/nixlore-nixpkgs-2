From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redfishtool: init at 1.1.8
Date: Fri, 13 Oct 2023 16:14:17 +0000
Message-ID: <260447.rc1358474083@nixpkgs.nixlore.dev>
In-Reply-To: <260447.patch.6eccad0f4eaf@nixpkgs.nixlore.dev>
References: <260447@nixpkgs.nixlore.dev> <260447.patch.6eccad0f4eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260447#discussion_r1358474083
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redfishtool/package.nix b/pkgs/by-name/re/redfishtool/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-X/G6osOHCBidKZG/Y2nmHadifDacJhjBIc7WYrUCPn8=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [ requests python-dateutil ];
> +
> +  meta = with lib; {
> +    description = "A Python34 program that implements a command line tool for accessing the Redfish API.";

```suggestion
    description = "A Python34 program that implements a command line tool for accessing the Redfish API";
```

no trailing coma
