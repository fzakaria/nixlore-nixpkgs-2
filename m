From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redpanda: mark broken
Date: Thu, 12 Oct 2023 18:26:21 +0000
Message-ID: <253549.c1760148293@nixpkgs.nixlore.dev>
In-Reply-To: <253549@nixpkgs.nixlore.dev>
References: <253549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253549#issuecomment-1760148293
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you intend to mark `redpanda` (`pkgs/servers/redpanda/default.nix`) instead of `redpanda-server` (`pkgs/servers/redpanda/server.nix`)? The linked issue is about `redpanda-server`. On master, `redpanda` builds fine if unmarked, while `redpanda-server` isn't marked and still fails.
