From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Thu, 08 Oct 2020 14:52:52 +0000
Message-ID: <93457.c705624871@nixpkgs.nixlore.dev>
In-Reply-To: <93457@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#issuecomment-705624871
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `closureInfo` should be a problem by itself.  It seems likely that on some place it's (unintentionally? transitively) required during evaluation already, but I haven't really looked.

EDIT: I suspect you can test with `--option allow-import-from-derivation false` even without cannons like `hydra-eval-jobs`.
