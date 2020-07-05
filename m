From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "cmake: only set output paths with multiple outputs"
Date: Sun, 05 Jul 2020 09:47:58 +0000
Message-ID: <92298.c653866457@nixpkgs.nixlore.dev>
In-Reply-To: <92298@nixpkgs.nixlore.dev>
References: <92298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92298#issuecomment-653866457
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we should include this in the current staging-next iteration already?  (#91090) I suspect the current state there might still be too broken by this to merge into master.  _In that case I'd probably also add some security updates with low risk of regressions (say, nss + ~sqlite~)._
