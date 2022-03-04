From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ejson2env: init at 2.0.2
Date: Fri, 04 Mar 2022 06:44:24 +0000
Message-ID: <162718.rc819304998@nixpkgs.nixlore.dev>
In-Reply-To: <162718.patch.d7560c178a55@nixpkgs.nixlore.dev>
References: <162718@nixpkgs.nixlore.dev> <162718.patch.d7560c178a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162718#discussion_r819304998
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ejson2env/default.nix b/pkgs/tools/admin/ejson2env/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-1nfMmjYKRo5vjOwLb3fX9SQ0CDHme1DAz0AGGpV4piI=";
> +  };
> +
> +  vendorSha256 = "sha256-v44iJv+qU3Nd8WwwOdBN5p+ea5o+fA0v5qzKQcBvwkM=";
> +
> +  proxyVendor = true;

`proxyVendor` isn't needed.
```suggestion
  vendorSha256 = "sha256-lais54Gm4UGJN8D+iFbP8utTfDr+v8qXZKLdpNKzJi8=";
```
