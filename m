From: "xin3liang" <xin3liang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DPDK building fails on arm64
Date: Wed, 12 Jan 2022 07:45:51 +0000
Message-ID: <154492.c1010736849@nixpkgs.nixlore.dev>
In-Reply-To: <154492@nixpkgs.nixlore.dev>
References: <154492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154492#issuecomment-1010736849
X-GitHub-Login: xin3liang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it needs to add path access into NixOS for '/sys/devices/system/cpu/cpu0/regs/identification/midr_el1'.  How?
