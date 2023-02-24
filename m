From: "haoxiangliew" <haoxiangliew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime-lite : 20.1.1.720 -> 22.1std.0.915
Date: Fri, 24 Feb 2023 21:52:01 +0000
Message-ID: <204401.c1444569696@nixpkgs.nixlore.dev>
In-Reply-To: <204401@nixpkgs.nixlore.dev>
References: <204401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204401#issuecomment-1444569696
X-GitHub-Login: haoxiangliew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update results in a core dump for quartus.
vsim (aka: QuestaSim) still works fine.

Using the following derivation, same as this PR's upstream
https://github.com/haoxiangliew/nixos/tree/master/packages/quartus-prime

![dump](https://user-images.githubusercontent.com/62730710/221300017-c152ff91-2cdd-4c25-b7e1-1da4a52af541.png)

systemd-coredump output:
[dump.txt](https://github.com/NixOS/nixpkgs/files/10829061/dump.txt)
