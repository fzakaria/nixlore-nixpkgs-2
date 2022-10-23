From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpki-client: init at 8.0
Date: Sun, 23 Oct 2022 23:31:51 +0000
Message-ID: <197445.rc1002790327@nixpkgs.nixlore.dev>
In-Reply-To: <197445.rc1002788959@nixpkgs.nixlore.dev>
References: <197445@nixpkgs.nixlore.dev> <197445.rc1002788959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197445#discussion_r1002790327
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rpki-arin-tal/default.nix b/pkgs/tools/networking/rpki-arin-tal/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    description = ''
> +       ARIN's RPKI Trust Anchor Locator (TAL)
> +       With downloading this package you aggree to the ARIN RPA 
> +       https://www.arin.net/resources/manage/rpki/rpa_092622.pdf
> +
> +       Context: https://mailman.nanog.org/pipermail/nanog/2022-October/220786.html

No, this is state the software works with, but doesn't have to. This does not affect the software's license.
