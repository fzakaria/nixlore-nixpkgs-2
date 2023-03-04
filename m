From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_multiple-outputs.sh:_silence_'rmdir:_failed_to_?= =?utf-8?q?remove_..._Directory_n=E2=80=A6?=
Date: Sat, 04 Mar 2023 09:54:10 +0000
Message-ID: <219182.c1454683090@nixpkgs.nixlore.dev>
In-Reply-To: <219182@nixpkgs.nixlore.dev>
References: <219182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219182#issuecomment-1454683090
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When there's this `find` as check, I'd think we don't need the `rmdir` afterwards and can directly do the print and multi-level removal?
