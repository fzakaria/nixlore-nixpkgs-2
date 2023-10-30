From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel AX210 family (Framework Laptop wifi) regression between kernel 6.4.15 and 6.5.1
Date: Mon, 30 Oct 2023 20:26:18 +0000
Message-ID: <255288.c1785981851@nixpkgs.nixlore.dev>
In-Reply-To: <255288@nixpkgs.nixlore.dev>
References: <255288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255288#issuecomment-1785981851
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some further testing, and this doesn't seem to be specifically a kernel version issue. Tested and found WiFi to be working in kernel 6.5.8, and after pinning the kernel to 6.4.15, rebooted and found WiFi no longer working
