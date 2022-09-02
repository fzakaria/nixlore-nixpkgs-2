From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] arduino-language-server: init at 0.7.1
Date: Fri, 02 Sep 2022 08:52:43 +0000
Message-ID: <189368.rc961450572@nixpkgs.nixlore.dev>
In-Reply-To: <189368@nixpkgs.nixlore.dev>
References: <189368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189368#discussion_r961450572
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-language-server/default.nix b/pkgs/development/embedded/arduino/arduino-language-server/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-FnkXtjktj22LCkmFPxzQ72qiVBC1WR/ZiwMsmZPL578=";
> +  };
> +
> +  subPackages = [ "." ];
> +
> +  vendorSha256 = "sha256-Xa26ilo95sQ/6dGvl4gB2bb0vzWXr+WPKLezAnZPeqM=";

```suggestion
  vendorHash = "sha256-Xa26ilo95sQ/6dGvl4gB2bb0vzWXr+WPKLezAnZPeqM=";
```
