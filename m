From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus: init at 3.4.3
Date: Tue, 04 Oct 2022 22:55:18 +0000
Message-ID: <170919.rc987394464@nixpkgs.nixlore.dev>
In-Reply-To: <170919.patch.978daf89ebf9@nixpkgs.nixlore.dev>
References: <170919@nixpkgs.nixlore.dev> <170919.patch.978daf89ebf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170919#discussion_r987394464
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/cyrus/default.nix b/pkgs/servers/mail/cyrus/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    ++ lib.optional withSQLite "--with-sqlite";
> +
> +  checkInputs = [ cunit ];
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://www.cyrusimap.org";
> +    description = "Cyrus IMAP is an email, contacts and calendar server.";

```suggestion
    description = "Cyrus IMAP is an email, contacts and calendar server";
```
https://github.com/NixOS/nixpkgs/blob/bcf1085724f62e860f2cddd2c6eaee7dceb22888/CONTRIBUTING.md?plain=1#L43
