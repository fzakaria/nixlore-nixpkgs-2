From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disable tpm-crb on riscv64
Date: Mon, 23 Jan 2023 14:22:26 +0000
Message-ID: <212268.c1400431208@nixpkgs.nixlore.dev>
In-Reply-To: <212268@nixpkgs.nixlore.dev>
References: <212268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212268#issuecomment-1400431208
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I digged into `Kconfig`, `tpm-crb` is behind `TCG_CRB`, which depends on `ACPI`.
