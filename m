From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knit: init at 1.1.1
Date: Thu, 27 Jul 2023 00:53:28 +0000
Message-ID: <245632.rc1275617952@nixpkgs.nixlore.dev>
In-Reply-To: <245632.patch.99782d462f5b@nixpkgs.nixlore.dev>
References: <245632@nixpkgs.nixlore.dev> <245632.patch.99782d462f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245632#discussion_r1275617952
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/knit/default.nix b/pkgs/development/tools/build-managers/knit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    vendorSha256 = "sha256-+IZFydwchHIMIvYmIgZ0uJKjW4aVBFuj3SQk58I0z/g=";
> +
> +    subPackages = [
> +      "cmd/knit"
> +    ];
> +
> +    ldflags = [
> +      "-s -w -X github.com/zyedidia/knit/info.Version=${version}"

```suggestion
      "-s"
      "-w"
      "-X github.com/zyedidia/knit/info.Version=${version}"
```
