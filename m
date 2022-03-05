From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 05 Mar 2022 22:55:17 +0000
Message-ID: <162624.rc820156134@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r820156134
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +      rev = "v${version}";
> +      sha256 = "sha256-ZmolXfGHg8akxICfU3HdQo1PScCPmp+6x6cabLnsufc=";
> +    };
> +
> +    format = "other";
> +
> +    patches = [
> +      ./static.patch

```suggestion
      # Allow setting the STATIC_ROOT from within the configuration
      ./static.patch
```

Explaining the reason for a patch makes for a higher quality package.
