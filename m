From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Purity checking should accept $TMP and not just /tmp
Date: Mon, 07 Sep 2020 17:46:13 +0000
Message-ID: <93560.c688454262@nixpkgs.nixlore.dev>
In-Reply-To: <93560@nixpkgs.nixlore.dev>
References: <93560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93560#issuecomment-688454262
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, in the Linux cases I saw, `$TMP` was used correctly and linking stuff inside `$TMP/` got newly refused (in the "usual" case of `TMP=/build`).
