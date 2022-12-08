From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Thu, 08 Dec 2022 08:59:50 +0000
Message-ID: <199363.rc1043088137@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1042804421@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1042804421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1043088137
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -16,7 +16,7 @@ let
>        # systemd/systemd#19604
>        description = ''
>          LDAP value - either a string, or an attrset containing
> -        <literal>path</literal> or <literal>base64</literal> for included

I know, but raw MarkDown is at least more readable than raw DocBook.
