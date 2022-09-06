From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: Add cacerts path to unixd service
Date: Tue, 06 Sep 2022 12:10:29 +0000
Message-ID: <189975.c1238061665@nixpkgs.nixlore.dev>
In-Reply-To: <189975@nixpkgs.nixlore.dev>
References: <189975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189975#issuecomment-1238061665
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixos/kanidm: Add cacerts path to unixd service

suggestion

> nixos/kanidm: Bind mount cacert path in unixd service

And similarly

>  This adds ssl bind paths to the unixd service file.

That does not come across clearly. What `BindReadOnlyPaths` does is create a bind mount from the path you mentioned, to the same path within the `TemporaryFilesystem`. How about

> This change bind mounts the cacert paths for the unixd service.
