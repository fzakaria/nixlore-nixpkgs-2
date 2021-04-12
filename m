From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update.py: allow to disable autocommit
Date: Mon, 12 Apr 2021 23:14:43 +0000
Message-ID: <119182.rc612012420@nixpkgs.nixlore.dev>
In-Reply-To: <119182.rc611687784@nixpkgs.nixlore.dev>
References: <119182@nixpkgs.nixlore.dev> <119182.rc611687784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119182#discussion_r612012420
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -460,6 +460,11 @@ def parse_args(editor: Editor):
>          default=30,
>          help="Number of concurrent processes to spawn.",
>      )
> +    parser.add_argument(
> +        "--no-commit", "-n", action="store_false", default=True,

I added an intermediate variable to make it more readable.
