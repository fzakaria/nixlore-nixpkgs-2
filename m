From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipyard: init at 0.1.17
Date: Sun, 29 Nov 2020 05:08:04 +0000
Message-ID: <94561.rc532156589@nixpkgs.nixlore.dev>
In-Reply-To: <94561.patch.6780f6c60714@nixpkgs.nixlore.dev>
References: <94561@nixpkgs.nixlore.dev> <94561.patch.6780f6c60714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94561#discussion_r532156589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/shipyard/default.nix b/pkgs/tools/virtualization/shipyard/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "0ycawkrbqrcivm7vxvqwyl6mlz7plbl5q2nryvhkr1l3wk4zbnk9";
> +  };
> +  vendorSha256 = "0bpx53b34a1g2gypiwmxz1d6m52dbi6xzh3diyr39v4z96f1c5zp";
> +
> +  buildFlagsArray = [
> +    "-ldflags="
> +    "-X"
> +    "main.version=${version}"

```suggestion
    "-ldflags="
    "-X"
    "-s"
    "-w"
    "main.version=${version}"
```
