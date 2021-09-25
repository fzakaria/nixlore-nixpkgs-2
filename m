From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cozy-drive: Add Cozy Drive package.
Date: Sat, 25 Sep 2021 02:14:24 +0000
Message-ID: <138730.rc715975739@nixpkgs.nixlore.dev>
In-Reply-To: <138730.patch.1a0b561c2148@nixpkgs.nixlore.dev>
References: <138730@nixpkgs.nixlore.dev> <138730.patch.1a0b561c2148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138730#discussion_r715975739
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -847,6 +847,12 @@ Superuser created successfully.
> [...]
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          The <literal>cozy-drive</literal> package has been added.
> +          v3.29.0.
> +        </para>
> +      </listitem>

Please drop this, otherwise the NixOS manual checks will fail.
