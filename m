From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use held back patchelf_0_15 to avoid upstream bug
Date: Sun, 19 Mar 2023 08:55:22 +0000
Message-ID: <221900.c1475157420@nixpkgs.nixlore.dev>
In-Reply-To: <221900@nixpkgs.nixlore.dev>
References: <221900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221900#issuecomment-1475157420
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It bothers me that the corruption didn't get detected within build of the corrupted package.  Therefore we might have more of these cases that don't get detected at Hydra.  Well, maybe it's OK-ish uncertainty for nixpkgs master.  Either way I hope the bug can be analyzed and fixed quickly upstream.
