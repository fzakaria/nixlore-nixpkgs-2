From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "release.nix: add aarch64-darwin as a supportedSystem"
Date: Mon, 31 May 2021 12:45:19 +0000
Message-ID: <125076.c851466448@nixpkgs.nixlore.dev>
In-Reply-To: <125076@nixpkgs.nixlore.dev>
References: <125076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125076#issuecomment-851466448
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Job count inside jobset?  I haven't mentioned here, but we've had the huge nixpkgs jobset as `staging-next` for a few weeks now.  There it seems harder to remove, because we surely want to detect huge aarch64-darwin regressions before they get into master.
