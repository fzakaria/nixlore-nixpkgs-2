From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghorg: init at 1.4.0
Date: Tue, 13 Oct 2020 00:28:36 +0000
Message-ID: <100350.rc503602476@nixpkgs.nixlore.dev>
In-Reply-To: <100350.patch.abb7f225ecbb@nixpkgs.nixlore.dev>
References: <100350@nixpkgs.nixlore.dev> <100350.patch.abb7f225ecbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100350#discussion_r503602476
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/ghorg/default.nix b/pkgs/applications/version-management/git-and-tools/ghorg/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "gabrie30";
> +    repo = "ghorg";
> +    rev = "${version}";
> +    sha256 = "0diwndkckv6fga45j9zngizycn5m71r67cziv0zrx6c66ssbj49w";
> +  };
> +

```suggestion
vendorSha256 = stdenv.lib.fakeSha256;
```

(And edit the value after.)
