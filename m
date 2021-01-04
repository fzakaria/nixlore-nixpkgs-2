From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dovecot: 2.3.11.3 -> 2.3.13
Date: Mon, 04 Jan 2021 17:13:31 +0000
Message-ID: <108404.rc551450882@nixpkgs.nixlore.dev>
In-Reply-To: <108404.patch.653f805f098d@nixpkgs.nixlore.dev>
References: <108404@nixpkgs.nixlore.dev> <108404.patch.653f805f098d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108404#discussion_r551450882
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dovecot.nix b/nixos/tests/dovecot.nix
> @@ -4,8 +4,11 @@ import ./make-test-python.nix {
>    machine = { pkgs, ... }: {
>      imports = [ common/user-account.nix ];
>      services.postfix.enable = true;
> -    services.dovecot2.enable = true;
> -    services.dovecot2.protocols = [ "imap" "pop3" ];
> +    services.dovecot2= {

Nit:

```suggestion
    services.dovecot2 = {
```
