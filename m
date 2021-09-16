From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viddy: init at 0.2.1
Date: Thu, 16 Sep 2021 18:46:02 +0000
Message-ID: <137833.rc710383788@nixpkgs.nixlore.dev>
In-Reply-To: <137833.patch.50e10fe084d4@nixpkgs.nixlore.dev>
References: <137833@nixpkgs.nixlore.dev> <137833.patch.50e10fe084d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137833#discussion_r710383788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/viddy/default.nix b/pkgs/tools/misc/viddy/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "1jn5p6rhvizz77qj24j1z241ifn3nz86zh9f3v7cv48z6z9n32vj";
> +  };
> +
> +  vendorSha256 = "b728d1f05adb0ef372fdc487bf59ed208dc70c329f7fd9ee1e7fddd5e3d4dc06";
> +
> +  meta = with lib; {
> +    description = "A modern watch command";
> +    homepage = "https://github.com/${owner}/${pname}";

```suggestion
    homepage = "https://github.com/sachaos/viddy";
```
