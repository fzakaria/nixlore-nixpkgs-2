From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Fri, 01 Oct 2021 14:35:52 +0000
Message-ID: <119638.rc720302530@nixpkgs.nixlore.dev>
In-Reply-To: <119638.patch.7856e40da626@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.patch.7856e40da626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r720302530
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -237,6 +237,12 @@
>     Some apps may require extra PHP extensions to be installed.
>     This can be configured with the <xref linkend="opt-services.nextcloud.phpExtraExtensions" /> setting.
>    </para>
> +
> +  <para>
> +   Alternatively, extra apps can also be declared in with the <xref linkend="opt-services.nextcloud.extraApps" /> setting.

"be declared with the"
