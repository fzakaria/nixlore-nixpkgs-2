From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: additional Python packages in test driver
Date: Wed, 25 May 2022 17:23:00 +0000
Message-ID: <174441.rc881923419@nixpkgs.nixlore.dev>
In-Reply-To: <174441.patch.2a750c302669@nixpkgs.nixlore.dev>
References: <174441@nixpkgs.nixlore.dev> <174441.patch.2a750c302669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174441#discussion_r881923419
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -380,3 +380,24 @@ with foo_running:
> [...]
> +
> +When additional Python libraries are required in the test script, they can be
> +added using the parameter `withAdditionalPythonPackages`. For example, you could add
> +`numpy` like this:
> +
> +```py
> +import ./make-test-python.nix {
> +  withAdditionalPythonPackages = p: [p.numpy];

I haven't seen `with*` in as a parameter before. How about `extraPythonPackages`?
