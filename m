From: "XapaJIaMnu" <XapaJIaMnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] translatelocally: update, fix aarch64, add model pkgs
Date: Fri, 15 Dec 2023 15:30:53 +0000
Message-ID: <258261.rc1428107376@nixpkgs.nixlore.dev>
In-Reply-To: <258261.rc1421567171@nixpkgs.nixlore.dev>
References: <258261@nixpkgs.nixlore.dev> <258261.rc1421567171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258261#discussion_r1428107376
X-GitHub-Login: XapaJIaMnu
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

Apologies for the late reply.

All the models are open source. The deployment script is this one: https://github.com/browsermt/students/blob/master/deploy.students.sh
If you submit a PR and modify it, translateLocally doesn't care what the naming scheme of the student models is.

Someone (IE me) would just have to rerun the deploy script to make the changes permanent.
