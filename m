From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,doc: use networkmanager and nmtui on the non-graphical installer for better UX
Date: Mon, 07 Nov 2022 10:30:53 +0000
Message-ID: <199777.rc1015254936@nixpkgs.nixlore.dev>
In-Reply-To: <199777.patch.379fb7b346b2@nixpkgs.nixlore.dev>
References: <199777@nixpkgs.nixlore.dev> <199777.patch.379fb7b346b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199777#discussion_r1015254936
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/installation/installing.chapter.xml b/nixos/doc/manual/from_md/installation/installing.chapter.xml
> @@ -255,54 +255,35 @@ $ sudo -i
> [...]
> -        <literal>wpa_cli</literal>. For most home networks, you need to
> -        type in the following commands:
> +        On the minimal installer, the configuration must be perfomed on
> +        the command line. To configure the wifi, first start the
> +        NetworkManager with
> +        <literal>sudo systemctl start NetworkManager</literal>, then run
> +        <literal>sudo ifwifi scan</literal> to scan for available
> +        networks. To connext to one of the networks, you need to type in

Typo: connext
