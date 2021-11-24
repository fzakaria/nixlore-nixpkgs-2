From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: add polling_condition
Date: Wed, 24 Nov 2021 19:05:18 +0000
Message-ID: <146905.rc756357434@nixpkgs.nixlore.dev>
In-Reply-To: <146905.patch.4e1556ed4d43@nixpkgs.nixlore.dev>
References: <146905@nixpkgs.nixlore.dev> <146905.patch.4e1556ed4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146905#discussion_r756357434
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -313,3 +315,52 @@ repository):
> [...]
> +machine.wait_until_succeeds("pgrep -x foo")
> +
> +with foo_running:
> +    ...  # Put `foo` through its paces
> +```
> +
> +
> +`polling_condition` takes the folloing (optional) arguments:

```suggestion
`polling_condition` takes the following (optional) arguments:
```
