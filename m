From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: patch CVE-2021-3520 and null pointer dereference
Date: Sun, 30 May 2021 18:08:14 +0000
Message-ID: <124567.c851038922@nixpkgs.nixlore.dev>
In-Reply-To: <124567@nixpkgs.nixlore.dev>
References: <124567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124567#issuecomment-851038922
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a patch is urgent, it could go directly to `staging-next`.  That should only expend some Hydra resources, depending on how far the rebuilds have progressed so far.  There are the stable branches (two now), so mass-rebuild patches aren't cheap in any case and will take time.  (And I know of noone who practically uses the no-rebuild approaches with nix; they aren't comfortable either.)
