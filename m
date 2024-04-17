From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Wed, 17 Apr 2024 11:35:39 +0000
Message-ID: <251598.c2061054426@nixpkgs.nixlore.dev>
In-Reply-To: <251598@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#issuecomment-2061054426
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 5¢ here are that I'm highly skeptical of adding this kind of database provisioning to NixOS, especially with this requiring so many patches as upstream doesn't want to cover provisioning as a use case. IMO this would work better as a separate Flake.
