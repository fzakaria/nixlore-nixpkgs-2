From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viddy: init at 0.2.1
Date: Tue, 14 Sep 2021 16:25:04 +0000
Message-ID: <137833.rc708439030@nixpkgs.nixlore.dev>
In-Reply-To: <137833.patch.50e10fe084d4@nixpkgs.nixlore.dev>
References: <137833@nixpkgs.nixlore.dev> <137833.patch.50e10fe084d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137833#discussion_r708439030
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/viddy/default.nix b/pkgs/tools/misc/viddy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1jn5p6rhvizz77qj24j1z241ifn3nz86zh9f3v7cv48z6z9n32vj";
> +  };
> +
> +  vendorSha256 = "b728d1f05adb0ef372fdc487bf59ed208dc70c329f7fd9ee1e7fddd5e3d4dc06";
> +
> +  meta = with lib; {
> +    description = "A modern watch command. Time machine and pager etc.";


```suggestion
    description = "A modern watch command";
```
