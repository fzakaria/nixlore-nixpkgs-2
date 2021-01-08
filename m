From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Fri, 08 Jan 2021 13:51:40 +0000
Message-ID: <97883.c756765682@nixpkgs.nixlore.dev>
In-Reply-To: <97883@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#issuecomment-756765682
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @misuzu have you tried **up**grading u-boot too?

`2021.01-rc5` is working, but it still hangs on "Starting kernel ..." without that kernel cmdline from https://github.com/NixOS/nixpkgs/pull/97883#issuecomment-756059726 even with `total_mem=4096` in `config.txt`.
