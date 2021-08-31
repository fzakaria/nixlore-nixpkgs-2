From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add some notes for `Error: Command "upgrade" is not defined.`
Date: Tue, 31 Aug 2021 15:36:33 +0000
Message-ID: <135958.rc699446271@nixpkgs.nixlore.dev>
In-Reply-To: <135958.patch.767bb4e4bbb9@nixpkgs.nixlore.dev>
References: <135958@nixpkgs.nixlore.dev> <135958.patch.767bb4e4bbb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135958#discussion_r699446271
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -84,47 +84,93 @@
> [...]
> +     </listitem>
> +     <listitem>
> +      <warning><para>Only perform the following measures on
> +      <emphasis>freshly installed instances!</emphasis></para></warning>
> +      <para>
> +       A re-run of the installer can be forced by <emphasis>deleting</emphasis>
> +       <filename>/var/lib/nextcloud/config/config.php</filename>. This is the only time
> +       where this is advisable because the fresh install doesn't have any state that can be lost.

Perhaps `This is the only time it is advisable...`
