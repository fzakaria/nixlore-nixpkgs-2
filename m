From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filtron: init at 0.2.0
Date: Sun, 22 Aug 2021 16:44:48 +0000
Message-ID: <93181.rc693527640@nixpkgs.nixlore.dev>
In-Reply-To: <93181.patch.64de340d726c@nixpkgs.nixlore.dev>
References: <93181@nixpkgs.nixlore.dev> <93181.patch.64de340d726c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93181#discussion_r693527640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/filtron/default.nix b/pkgs/servers/filtron/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "filtron";
> +    rev = "v${version}";
> +    sha256 = "18d3h0i2sfqbc0bjx26jm2n9f37zwp8z9z4wd17sw7nvkfa72a26";
> +  };
> +
> +  vendorSha256 = "05q2g591xl08h387mm6njabvki19yih63dfsafgpc9hyk5ydf2n9";
> +
> +  doCheck = false;

No tests? Please add a comment.
