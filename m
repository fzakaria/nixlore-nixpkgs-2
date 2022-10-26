From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] staging-next-22.05 - iteration 13 - 2022-10-21
Date: Wed, 26 Oct 2022 06:56:48 +0000
Message-ID: <197057.c1291583995@nixpkgs.nixlore.dev>
In-Reply-To: <197057@nixpkgs.nixlore.dev>
References: <197057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197057#issuecomment-1291583995
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose let's skip `*-darwin` for this iteration again, as huge darwin rebuilds are incoming soon (`curl`, then critical `openssl` in a few days).

EDIT: in the end it got just a bit delayed, not skipped, as the security parts were just on `openssl_3` which isn't a large rebuild on 22.05.
