From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: set withTpm2Tss and withUserDb to true on musl
Date: Tue, 13 Sep 2022 09:36:58 +0000
Message-ID: <191030.c1245153012@nixpkgs.nixlore.dev>
In-Reply-To: <191030@nixpkgs.nixlore.dev>
References: <191030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191030#issuecomment-1245153012
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, utmp should stay disabled on musl. Only withTpm2Tss and withUserDb can be enabled.

We can just leave this open until #191032 reaches staging and then I rebase
