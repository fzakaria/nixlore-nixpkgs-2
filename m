From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: darwin: disable hanging test completion
Date: Fri, 08 Oct 2021 12:24:44 +0000
Message-ID: <140970.c938600905@nixpkgs.nixlore.dev>
In-Reply-To: <140970@nixpkgs.nixlore.dev>
References: <140970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140970#issuecomment-938600905
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK to merge to master in terms of rebuilds, because we do not have git binaries for (x86_64-)darwin in there: https://hydra.nixos.org/build/155341396   EDIT: and also https://hydra.nixos.org/build/155355708

The stuck state on Hydra doesn't seem related.  The machines [are rotting](https://hydra.nixos.org/machines) apparently, with many _other_ builds stuck for days.
