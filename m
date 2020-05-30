From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_can=E2=80=99t_be_installed_on_MBR+UEFI_system?=
Date: Sat, 30 May 2020 06:15:19 +0000
Message-ID: <89197.c636284173@nixpkgs.nixlore.dev>
In-Reply-To: <89197@nixpkgs.nixlore.dev>
References: <89197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89197#issuecomment-636284173
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have your terminology consistent within this question but you absolutely do need a `boot` partition in all 4 {UEFI,BIOS}+{MBR,GPT} combinations. In the UEFI case your boot partition would be a mounting of your `ESP`. In BIOS case, either make a partition or just use a a directory.
