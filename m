From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] translatelocally: update, fix aarch64, add model pkgs
Date: Sat, 09 Dec 2023 20:32:05 +0000
Message-ID: <258261.rc1421567171@nixpkgs.nixlore.dev>
In-Reply-To: <258261.patch.3f9ea3227961@nixpkgs.nixlore.dev>
References: <258261@nixpkgs.nixlore.dev> <258261.patch.3f9ea3227961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258261#discussion_r1421567171
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/translatelocally-models/models.json b/pkgs/misc/translatelocally-models/models.json
> @@ -0,0 +1,382 @@
> [...]
> +        "cs": "Czech"
> +      },
> +      "trgTag": "en",
> +      "repository": "Bergamot",
> +      "version": 1,
> +      "API": 1,
> +      "checksum": "3714539160d5b4dce3ce0d829939315e3daffeaff53647249cc6336d745c09f2",
> +      "url": "https://data.statmt.org/bergamot/models/csen/csen.student.base.tar.gz",

I see a risk of these FODs breaking.
I see you're listed upstream as a contributor. Is it possible to somehow version these URLs, or are the artifacts intended to stay fixed?
