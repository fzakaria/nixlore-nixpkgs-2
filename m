From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rl-2105: add hookification of buildRustPackage
Date: Mon, 01 Mar 2021 08:36:21 +0000
Message-ID: <114731.rc584526658@nixpkgs.nixlore.dev>
In-Reply-To: <114731.patch.3faea849b9bc@nixpkgs.nixlore.dev>
References: <114731@nixpkgs.nixlore.dev> <114731.patch.3faea849b9bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114731#discussion_r584526658
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -745,6 +745,40 @@ self: super:
> [...]
> +   <listitem>
> +    <para>
> +     The <literal>rustPlatform.buildRustPackage</literal> function is split into several hooks:
> +     <package>cargoSetupHook</package> to set up vendoring for Cargo-based projects,
> +     <package>cargoBuildHook</package> to build a project using Cargo,
> +     <package>cargoInstallHook</package> to install project using Cargo, and
> +     <package>cargoCheckHook</package> to run tests in Cargo-based projects. With this change,
> +     mixed-language projects can use the relevant hooks within other builders than

```suggestion
     mixed-language projects can use the relevant hooks within builders other than
```
