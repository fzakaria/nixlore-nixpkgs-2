From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensearch-cli cannot find java "in bundled sdk"
Date: Fri, 07 Jun 2024 23:20:33 +0000
Message-ID: <237057.c2155688195@nixpkgs.nixlore.dev>
In-Reply-To: <237057@nixpkgs.nixlore.dev>
References: <237057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237057#issuecomment-2155688195
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot all `opensearch` without creating a "data dir" on your own.  See here https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/search/opensearch.nix#L197

You should use the service, that does everything for you
