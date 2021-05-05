From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/jenkins: add `withCli` option
Date: Wed, 05 May 2021 18:07:25 +0000
Message-ID: <121756.c832899212@nixpkgs.nixlore.dev>
In-Reply-To: <121756@nixpkgs.nixlore.dev>
References: <121756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121756#issuecomment-832899212
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea to use `JENKINS_URL`.

As for the `jenkins-cli` creation using `writeShellScriptBin`, it looks more nix-y, but only in appearance, as it creates a script in the store that relies on a file `jenkins-cli.jar` that is not...
