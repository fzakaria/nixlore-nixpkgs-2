From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 06:19:47 +0000
Message-ID: <221109.rc1138175732@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1135332906@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1135332906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1138175732
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config-standard.nix b/nixos/lib/eval-config-standard.nix
> @@ -0,0 +1,68 @@
> [...]
> +                      `config._module.args` should be preferred when possible.
> +
> +    Return:
> +
> +      An attribute set containing `config.system.build.toplevel` among other
> +      attributes. See `lib.evalModules` in the Nixpkgs library.
> +
> +   */

Suggestively addressed in the PR, now.
To make the doc story work, the public testing interface also needs a section.
I added a placeholder and merging this PR would probably (forcibly) create a documentation dependency on the testing lib.

Otherwise, there won't be a spot in the docs where to anchor this.
