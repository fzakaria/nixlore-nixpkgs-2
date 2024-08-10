From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Sat, 10 Aug 2024 23:31:02 +0000
Message-ID: <251598.c2282312577@nixpkgs.nixlore.dev>
In-Reply-To: <251598@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#issuecomment-2282312577
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using a [custom module for Kanidm](https://github.com/TheRealGramdalf/nixos/blob/566026acde5d01f8af136c02dc38a6de152964d7/mods/nixos/kani.nix) (essentially the current module with a couple tweaks), with the primary change being in the systemd service definition - all three have their type set to `notify` as per [a discussion with upstream](https://github.com/kanidm/kanidm/discussions/2892).

Should I wait to open a PR until this gets merged, or would it be better to tack it on to the end of this one somehow? If it's the former, I could also include the `lib.*` changes since everything else I'd be adding is relatively simple.
