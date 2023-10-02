From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken genJqSecretsReplacementSnippet for jq 1.7
Date: Mon, 02 Oct 2023 10:03:37 +0000
Message-ID: <257932.c1742737112@nixpkgs.nixlore.dev>
In-Reply-To: <257932@nixpkgs.nixlore.dev>
References: <257932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257932#issuecomment-1742737112
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested by importing `nixpkgs/master`, targeting the hash of your merge into `master`into my system flake and using it as an overlay for that specific part of the library. Here's my `/etc/nixos/flake.nix`

@brotherdust Could you post the whole generated script from `/nix/store/nfh5j83i96wqzsf1zzbm4ls7x3hni009-gitlab-config` ? Maybe just redact it enough to be useful.

I suspect that this might be a different issue because the code here is not the same as the one this PR is fixing.
