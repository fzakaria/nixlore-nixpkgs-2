From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rl-2105: add hookification of buildRustPackage
Date: Thu, 04 Mar 2021 10:19:38 +0000
Message-ID: <114731.rc587340138@nixpkgs.nixlore.dev>
In-Reply-To: <114731.rc584526491@nixpkgs.nixlore.dev>
References: <114731@nixpkgs.nixlore.dev> <114731.rc584526491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114731#discussion_r587340138
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -745,6 +745,40 @@ self: super:
> [...]
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     The <literal>rustPlatform.buildRustPackage</literal> function is split into several hooks:
> +     <package>cargoSetupHook</package> to set up vendoring for Cargo-based projects,
> +     <package>cargoBuildHook</package> to build a project using Cargo,
> +     <package>cargoInstallHook</package> to install project using Cargo, and

Thanks! I have added both your corrections.
