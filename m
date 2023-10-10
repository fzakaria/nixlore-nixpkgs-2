From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synapse: doc: suggest LoadCredential before nixops/sops
Date: Tue, 10 Oct 2023 20:32:06 +0000
Message-ID: <260212.c1756183217@nixpkgs.nixlore.dev>
In-Reply-To: <260212@nixpkgs.nixlore.dev>
References: <260212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260212#issuecomment-1756183217
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tip: you can use /$CREDENTIALS_DIRECTORY/matrix-shared-secret to trick the check.

Oh, that's nice I've updated it to that!
I don't suppose you have another trick to hide the systemd service name by accessing it through `services.matrix-synapse.something` instead of `sytemd.services.matrix-synapse` ?

> If such a section exists, we should just link it here and remove the rest.

Agreed. There was something so I just built on it, but if there's something common it'd be better to share. Looking for 'LoadCredential" in all *.md files only found ths and a mention in nixos/modules/security/acme/default.md so I can confirm there doesn't seem to be anything yet.
