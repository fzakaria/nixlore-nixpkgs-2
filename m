From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-06-10
Date: Sat, 18 Jun 2022 09:51:51 +0000
Message-ID: <177171.c1159413394@nixpkgs.nixlore.dev>
In-Reply-To: <177171@nixpkgs.nixlore.dev>
References: <177171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177171#issuecomment-1159413394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise I'm not aware of any merge blockers.  Some builds regress, usually that seems related to the python upgrade (3.9 -> 3.10), but even more builds get fixed apparently.

- aarch64-darwin: https://hydra.nixos.org/eval/1767481?compare=1767718
- others: https://hydra.nixos.org/eval/1767481?compare=1767620

We might want to wait a bit for aarch64-linux builders to catch up, too.
