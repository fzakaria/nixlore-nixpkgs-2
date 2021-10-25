From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nali: init at 0.3.1
Date: Mon, 25 Oct 2021 11:31:23 +0000
Message-ID: <142832.rc735508415@nixpkgs.nixlore.dev>
In-Reply-To: <142832@nixpkgs.nixlore.dev>
References: <142832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142832#discussion_r735508415
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nali-go/default.nix b/pkgs/tools/networking/nali-go/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +  vendorSha256 = "nOHwXGWD5uRTuflL2pCUDOdl/JaNIunRCplpaYEdF58=";
> +
> +  subPackages = [ "." ];
> +  runVend = true;
> +
> +  meta = with lib; {
> +    description = "An offline tool for querying IP geographic information and CDN provider.";

```suggestion
    description = "An offline tool for querying IP geographic information and CDN provider";
```

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes, section "meta.description"
