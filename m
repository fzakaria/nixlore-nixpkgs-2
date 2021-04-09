From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tailscale: add openresolv to path
Date: Fri, 09 Apr 2021 19:45:19 +0000
Message-ID: <118742.c816927881@nixpkgs.nixlore.dev>
In-Reply-To: <118742@nixpkgs.nixlore.dev>
References: <118742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118742#issuecomment-816927881
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More generally, this is a problem with NixOS: there's not good way to figure out "how did the user want DNS to be managed?" Depending on your configuration.nix, the correct answer might be resolved, networkmanager, openresolv, or "none of the above".

What if the tool that is enabled in the `configuration.nix` for managing network is made available to the tailscale service. Then, I suppose it simplifies the heuristic by checking whether any of the following is available `bin/resolvconf`, `bin/NetworkManager`, `bin/systemd-resolve`?
