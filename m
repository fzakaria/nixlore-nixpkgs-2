From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mark: init at version 3.5
Date: Thu, 28 Jan 2021 08:06:52 +0000
Message-ID: <110996.rc565889559@nixpkgs.nixlore.dev>
In-Reply-To: <110996.patch.a486c97544a5@nixpkgs.nixlore.dev>
References: <110996@nixpkgs.nixlore.dev> <110996.patch.a486c97544a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110996#discussion_r565889559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mark/default.nix b/pkgs/tools/text/mark/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev    = "${version}";
> +    sha256 = "0za4n2caqr3gflfxr1hdd328g7r52h7x0ws7r9mjvdnmwjgc0b2b";
> +  };
> +
> +  vendorSha256 = "1hvizcg5b3y2qgjiw77rb795xz9w1dzr3b8q2ji48ihll27g9f0m";
> +
> +
> +  meta = with stdenv.lib; {

```suggestion
  vendorSha256 = "1hvizcg5b3y2qgjiw77rb795xz9w1dzr3b8q2ji48ihll27g9f0m";

  meta = with lib; {
```
