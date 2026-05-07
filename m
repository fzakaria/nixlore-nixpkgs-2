From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: deprecate format and default to pyproject
Date: Thu, 07 May 2026 15:54:29 +0000
Message-ID: <253154.c4398703524@nixpkgs.nixlore.dev>
In-Reply-To: <253154@nixpkgs.nixlore.dev>
References: <253154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253154#issuecomment-4398703524
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is dropping format still the plan? I am still unclear on what you want to do with the wheel format.

@mweinelt are there any issues with using `pyproject = false` with `wheelUnpackHook`? I found [jax-cuda12-pjrt](https://github.com/NixOS/nixpkgs/blob/db1838664d28a30155d48dd76ca6915c33598ff6/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix) and [jax-cuda12-plugin](https://github.com/NixOS/nixpkgs/blob/db1838664d28a30155d48dd76ca6915c33598ff6/pkgs/development/python-modules/jax-cuda12-plugin/default.nix) which are doing this
