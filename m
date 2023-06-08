From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable/master. CA cert error
Date: Thu, 08 Jun 2023 02:24:35 +0000
Message-ID: <236561.c1581793486@nixpkgs.nixlore.dev>
In-Reply-To: <236561@nixpkgs.nixlore.dev>
References: <236561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236561#issuecomment-1581793486
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same after `nix flake update` today -- my metadata:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 23.11 (Tapir), 23.11.20230606.4729ffa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.0`
 - nixpkgs: `/nix/store/ain1lgmwvhc90yhw1rki6c7xhb0jp2hj-source`
 ```
Anecdotally I get `error: Peer certificate cannot be authenticated with given CA certificates` on my previous generation where Steam works and current where it doesn't work, but `dirname: /home/username/.local/share/Steam/ubuntu12_32/steam-runtime/lib/x86_64-linux-gnu/libattr.so.1: version 
'ATTR_1.3' not found (required by dirname)` is only present on a generation where Steam does not work.
