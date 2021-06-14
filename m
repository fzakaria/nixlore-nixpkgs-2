From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Mon, 14 Jun 2021 15:18:00 +0000
Message-ID: <123896.rc651044046@nixpkgs.nixlore.dev>
In-Reply-To: <123896.rc651041787@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.rc651041787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r651044046
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mjolnir.nix b/nixos/modules/services/matrix/mjolnir.nix
> @@ -0,0 +1,239 @@
> +{ config, lib, pkgs, ... }:

After consenting, I get another error that kills the bot but exits with success:
```
Jun 14 15:17:15 kif mjolnir[29663]: Mon, 14 Jun 2021 15:17:15 GMT [ERROR] [MatrixHttpClient (REQ-4)] { errcode: 'M_FORBIDDEN', error: 'You are not invited to this room.' }
Jun 14 15:17:15 kif mjolnir[29663]: (node:29663) UnhandledPromiseRejectionWarning: #<IncomingMessage>
Jun 14 15:17:15 kif mjolnir[29663]: (node:29663) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
Jun 14 15:17:15 kif mjolnir[29663]: (node:29663) [DEP0018] DeprecationWarning: Unhandled promise rejections are deprecated. In the future, promise rejections that are not handled will terminate the Node.js process with a non-zero exit code.
```
