From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k2tf: init at 0.5.0
Date: Thu, 25 Feb 2021 13:54:33 +0000
Message-ID: <114359.rc582849872@nixpkgs.nixlore.dev>
In-Reply-To: <114359.patch.0693022bb2a7@nixpkgs.nixlore.dev>
References: <114359@nixpkgs.nixlore.dev> <114359.patch.0693022bb2a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114359#discussion_r582849872
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/k2tf/default.nix b/pkgs/development/tools/misc/k2tf/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    owner = "sl1pm4t";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0i1bhn0sccvnqbd4kv2xgng5r68adhcc61im2mn8hxmds5nf6in2";
> +  };
> +
> +  vendorSha256 = "1c2mwhrj0xapc661z1nb6am4qq3rd1pvbvjaxikjyx95n0gs8gjk";
> +

Could you please check if you could set the version?

```bash
buildFlagsArray+=("-ldflags" "-s" "-w" "-X whatever=v${version}")
```
