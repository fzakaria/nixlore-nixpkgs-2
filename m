From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/meta: add getLicenseFromSpdxId function (resumed)
Date: Thu, 25 Nov 2021 20:08:34 +0000
Message-ID: <141856.rc757110543@nixpkgs.nixlore.dev>
In-Reply-To: <141856.r816276770@nixpkgs.nixlore.dev>
References: <141856@nixpkgs.nixlore.dev> <141856.r816276770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141856#discussion_r757110543
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -1376,6 +1376,17 @@ Superuser created successfully.
> [...]
> +        <para>
> +          <literal>yarn2nix-moretea.spdxLicense</literal> is now renamed
> +          to <literal>yarn2nix-moretea.getLicenseFromSpdxId</literal>,
> +          and is now derived from the new
> +          <literal>lib.meta.getLicenseFromSpdxId</literal>. The renamed
> +          function is only referenced by
> +          <literal>yarn2nix-moretea.mkYarnPackage</literal> in Nixpkgs
> +          so far.

This information will get oudated quickly, and isn't that useful for the release notes IMO.
```suggestion
          <literal>lib.meta.getLicenseFromSpdxId</literal>.
```
