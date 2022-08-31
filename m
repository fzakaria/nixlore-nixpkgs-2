From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/*: (maybe) finish description markdown conversion
Date: Wed, 31 Aug 2022 14:24:26 +0000
Message-ID: <188993.rc959653643@nixpkgs.nixlore.dev>
In-Reply-To: <188993.rc959615381@nixpkgs.nixlore.dev>
References: <188993@nixpkgs.nixlore.dev> <188993.rc959615381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188993#discussion_r959653643
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/meshcentral.nix b/nixos/modules/services/admin/meshcentral.nix
> @@ -13,15 +13,13 @@ in with lib; {
> [...]
> -          <listitem><para><link xlink:href="https://github.com/Ylianst/MeshCentral/blob/master/sample-config.json">simple sample configuration</link></para></listitem>
> -          <listitem><para><link xlink:href="https://github.com/Ylianst/MeshCentral/blob/master/sample-config-advanced.json">complex sample configuration</link></para></listitem>
> -          <listitem><para><link xlink:href="https://www.meshcommander.com/meshcentral2">Old homepage) with documentation link</link></para></listitem>
> -        </itemizedlist>
> +        - [JSON Schema definition](https://github.com/Ylianst/MeshCentral/blob/master/meshcentral-config-schema.json)
> +        - [simple sample configuration](https://github.com/Ylianst/MeshCentral/blob/master/sample-config.json)
> +        - [complex sample configuration](https://github.com/Ylianst/MeshCentral/blob/master/sample-config-advanced.json)
> +        - [Old homepage) with documentation link](https://www.meshcommander.com/meshcentral2)

already existed previously, but we'll remove it.
