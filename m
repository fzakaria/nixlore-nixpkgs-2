From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.maturinBuildHook: fix postBuild hook to use ./dist contract
Date: Mon, 17 Jul 2023 15:46:23 +0000
Message-ID: <243859.rc1265565295@nixpkgs.nixlore.dev>
In-Reply-To: <243859.patch.670a15018d8e@nixpkgs.nixlore.dev>
References: <243859@nixpkgs.nixlore.dev> <243859.patch.670a15018d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243859#discussion_r1265565295
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/plugins/rendezvous.nix b/pkgs/servers/matrix-synapse/plugins/rendezvous.nix

small nit: there is a typo in the commit message, the attribute should be `matrix-synapse-plugins.matrix-http-rendezvous-synapse`
