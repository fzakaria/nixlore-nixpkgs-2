From: "artemislena" <artemislena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent dhcpcd update breaks dhcpcd if Graphene's hardened_malloc is used
Date: Wed, 22 Dec 2021 14:44:17 +0000
Message-ID: <151696.c999628043@nixpkgs.nixlore.dev>
In-Reply-To: <151696@nixpkgs.nixlore.dev>
References: <151696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151696#issuecomment-999628043
X-GitHub-Login: artemislena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![](https://plik.artemislena.eu/file/kemt9ouLZhgnpWaR/DRR9gl8j38Q6lvnG/dhcpcd_log_x86_64.jpg)

We noted that it does seem broken on both x86_64 and ARM64, however, all machines were using the hardened kernel (as well as various other hardening options, specified in the configs linked above).
