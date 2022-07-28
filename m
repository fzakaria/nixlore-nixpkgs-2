From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 22:11:50 +0000
Message-ID: <176557.rc932719091@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932719091
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -33,3 +35,11 @@ $ ./result/bin/nixos-test-driver --keep-vm-state
> [...]
> +
> +## Interactive-only test configuration {#sec-nixos-test-interactive-configuration}
> +
> +You can add configuration that is specific to the interactive test driver,
> +by adding to the `interactive` option, which is copy of the regular test options
> +namespace, which is used by the interactive test driver.
> +This is useful for troubleshooting adaptations that you don't want to apply to
> +regular test runs.

```suggestion
You can add configuration that is specific to the interactive test driver by adding to the `interactive` option.
`interactive` is a copy of the regular test options namespace, and is used by the interactive test driver.
It can be helpful for troubleshooting changes that you don't want to apply to regular test runs.
```
