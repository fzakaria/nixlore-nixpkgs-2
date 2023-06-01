From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [23.05]Build failure: uboot for riscv
Date: Thu, 01 Jun 2023 11:21:18 +0000
Message-ID: <235179.c1571864947@nixpkgs.nixlore.dev>
In-Reply-To: <235179@nixpkgs.nixlore.dev>
References: <235179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235179#issuecomment-1571864947
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was changed in binutils 2.38 according to the patch so that zifenci and zicsr were not enabled by default.
