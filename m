From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Thu, 08 Dec 2022 00:20:07 +0000
Message-ID: <199363.rc1042804421@nixpkgs.nixlore.dev>
In-Reply-To: <199363.patch.16bf4f1db010@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.patch.16bf4f1db010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1042804421
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -16,7 +16,7 @@ let
>        # systemd/systemd#19604
>        description = ''
>          LDAP value - either a string, or an attrset containing
> -        <literal>path</literal> or <literal>base64</literal> for included

just notice that type descriptions aren't rendered as MD yet. this isn't technically correct yet?
