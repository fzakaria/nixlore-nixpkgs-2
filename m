From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] octosql: init at 0.9.3
Date: Fri, 09 Sep 2022 14:15:01 +0000
Message-ID: <190467.rc967121564@nixpkgs.nixlore.dev>
In-Reply-To: <190467.patch.d4fd52acde1e@nixpkgs.nixlore.dev>
References: <190467@nixpkgs.nixlore.dev> <190467.patch.d4fd52acde1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190467#discussion_r967121564
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/octosql/default.nix b/pkgs/tools/misc/octosql/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo   = pname;
> +    rev    = "v" + version;
> +    sha256 = "sha256-Y6kKYW79415nCJkcIKQjcBQiFZrRCJ8If65lV9wmNFA=";
> +  };
> +
> +  vendorSha256 = "sha256-ukNjLk1tTdw0bwXaYAEDuHfzxHuAX1xyqRqC6wmW/H4=";
> +
> +  ldflags = [ "-s" "-w" "-X" "github.com/cube2222/octosql/cmd.VERSION=${version}" ];

```suggestion
  ldflags = [ "-s" "-w" "-X github.com/cube2222/octosql/cmd.VERSION=${version}" ];
```
