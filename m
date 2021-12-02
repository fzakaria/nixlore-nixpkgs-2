From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drbd: update, fix, add test
Date: Thu, 02 Dec 2021 00:18:21 +0000
Message-ID: <148061.rc760670380@nixpkgs.nixlore.dev>
In-Reply-To: <148061.patch.036b9094211e@nixpkgs.nixlore.dev>
References: <148061@nixpkgs.nixlore.dev> <148061.patch.036b9094211e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148061#discussion_r760670380
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd/default.nix b/pkgs/os-specific/linux/drbd/default.nix
> @@ -1,49 +1,128 @@
> [...]
> +                  "${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd"
> +    }
> +    patch_docbook45 documentation/v9/drbd.conf.xml.in
> +    patch_docbook45 documentation/v9/drbdsetup.xml.in
> +    patch_docbook45 documentation/v84/drbdsetup.xml
> +    patch_docbook45 documentation/v84/drbd.conf.xml
> +    # The ja documentation is disabled because:
> +    # make[1]: Entering directory '/build/drbd-utils-9.16.0/documentation/ja/v84'

Any chance of filing an issue upstream about this?
