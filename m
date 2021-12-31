From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcp: init at 0.4.0
Date: Fri, 31 Dec 2021 04:49:17 +0000
Message-ID: <152869.rc776924883@nixpkgs.nixlore.dev>
In-Reply-To: <152869.patch.9e0ad1cf1f18@nixpkgs.nixlore.dev>
References: <152869@nixpkgs.nixlore.dev> <152869.patch.9e0ad1cf1f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152869#discussion_r776924883
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pcp/default.nix b/pkgs/tools/misc/pcp/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-fXDOOxkl4Rws28uUmOO4MxljrJPIXgWo9YYkKazr18A=";
> +
> +  runVend = true;
> +
> +  meta = with lib; {
> +    description = "Command line peer-to-peer data transfer tool based on libp2p.";

Descriptions should not end with a full stop
```suggestion
    description = "Command line peer-to-peer data transfer tool based on libp2p";
```
