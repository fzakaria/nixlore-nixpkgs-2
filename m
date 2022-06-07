From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: sbsign warns about gaps in the section table and Secure Boot fails
Date: Tue, 07 Jun 2022 15:26:08 +0000
Message-ID: <176584.c1148824075@nixpkgs.nixlore.dev>
In-Reply-To: <176584@nixpkgs.nixlore.dev>
References: <176584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176584#issuecomment-1148824075
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's more likely a problem of sbsigntools: https://git.kernel.org/pub/scm/linux/kernel/git/jejb/sbsigntools.git/commit/?id=98d3ce77b4960785c5180277989542bfb90a9666

Does your hardware still correctly validate the signature with this patch applied?
