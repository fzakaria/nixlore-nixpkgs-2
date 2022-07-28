From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 22:29:24 +0000
Message-ID: <176557.rc932727382@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc932723138@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc932723138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932727382
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -34,7 +37,65 @@ when switching between consoles, and so on. An interesting multi-node test is
> [...]
> -There are a few special NixOS configuration options for test VMs:
> +## Calling a test {#sec-calling-nixos-tests}
> +
> +Tests are invoked a bit differently depending on whether the test lives in NixOS or in another project.
> +
> +### Testing within NixOS {#sec-call-nixos-test-in-nixos}
> +
> +Test modules can be instantiated into derivations in multiple ways.

```suggestion
```

Actually this is stating the obvious, because the three variants follow immediately and there is nothing else in this section. We can remove it.
