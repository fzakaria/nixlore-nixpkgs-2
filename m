From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add programs.smartctl.enable option
Date: Tue, 26 Jul 2022 09:51:13 +0000
Message-ID: <182824.c1195265714@nixpkgs.nixlore.dev>
In-Reply-To: <182824@nixpkgs.nixlore.dev>
References: <182824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182824#issuecomment-1195265714
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>After many attempts I got it working with capabilities = "cap_dac_override,cap_sys_admin+p" on a system with an NVMe drive. However, that failed in a scary way on a SATA system:

For the record, this seems to work for both SATA and NVMe drives: `capabilities = "cap_dac_override,cap_sys_admin,cap_sys_rawio+p"`.

(But who knows if there are other capabilities required for other interfaces?)
