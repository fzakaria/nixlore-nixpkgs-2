From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] translatelocally: update, fix aarch64, add model pkgs
Date: Sat, 09 Dec 2023 21:29:05 +0000
Message-ID: <258261.rc1421573207@nixpkgs.nixlore.dev>
In-Reply-To: <258261.rc1421567171@nixpkgs.nixlore.dev>
References: <258261@nixpkgs.nixlore.dev> <258261.rc1421567171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258261#discussion_r1421573207
X-GitHub-Login: pacien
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

I believe that's a question/request for @XapaJIaMnu, @jelmervdl, @kpu:

Would it be possible to put the model archives at some unique and fixed
location for each version?

Something like […]/csen.student.base.**v1.37145391**.tar.gz for the v1.

This would avoid discrepencies between the pinned/cache model index in case of
future in-place updates.
