From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsbsms: init at 2.0.2 and 2.3.0
Date: Tue, 09 Nov 2021 04:13:54 +0000
Message-ID: <145154.rc745275663@nixpkgs.nixlore.dev>
In-Reply-To: <145154.patch.d73c2f3a0e77@nixpkgs.nixlore.dev>
References: <145154@nixpkgs.nixlore.dev> <145154.patch.d73c2f3a0e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145154#discussion_r745275663
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsbsms/default.nix b/pkgs/development/libraries/libsbsms/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    inherit pname;
> +    version = "2.3.0";
> +    url = "https://github.com/claytonotey/${pname}/archive/refs/tags/${version}.tar.gz";
> +    sha256 = "sha256-T4jRUrwG/tvanV1lUX1AJUpzEMkFBgGpMSIwnUWv0sk=";
> +    homepage = "https://github.com/claytonotey/libsbsms";
> +  };
> +
> +  libsbsms = libsbsms_2_0_2;

curious as to why the older one is the default... seems reversed.
