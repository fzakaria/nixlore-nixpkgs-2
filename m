From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Sat, 20 May 2023 08:07:52 +0000
Message-ID: <232679.c1555848209@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1555848209
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> well the default value for settings (checked in the repl):

How did you check that @Lassulus ? Do you think it is even possible to truely set `default = {}`? I'd like to play with that too.

I have proposed an alternative fix to this issue at #232969 - touching only the documentation for the `services.syncthing.settings` option instructing how to completely disable `syncthing-init.service`.
