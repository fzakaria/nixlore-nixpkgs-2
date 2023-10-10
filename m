From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synapse: doc: suggest LoadCredential before nixops/sops
Date: Tue, 10 Oct 2023 20:37:04 +0000
Message-ID: <260212.c1756194947@nixpkgs.nixlore.dev>
In-Reply-To: <260212@nixpkgs.nixlore.dev>
References: <260212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260212#issuecomment-1756194947
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tip: you can use `/$CREDENTIALS_DIRECTORY/matrix-shared-secret` to trick the check.

you can also inject arbitraty synapse command line arguments by adding spaces to an `extraConfigFiles` entry. this is a bug, not a feature
