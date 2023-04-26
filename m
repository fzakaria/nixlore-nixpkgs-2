From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl: Fix isl 0.20 on riscv due to out of date config.guess
Date: Wed, 26 Apr 2023 10:40:57 +0000
Message-ID: <227383.c1523203646@nixpkgs.nixlore.dev>
In-Reply-To: <227383@nixpkgs.nixlore.dev>
References: <227383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227383#issuecomment-1523203646
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple option might be to add the dependency optionally, only on platforms where it might be needed.  (or at least exclude platforms where we care about bootstrap speed)
