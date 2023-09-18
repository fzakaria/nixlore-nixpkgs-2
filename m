From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Storage issues on XPS 15 9560 due to kernel regression; failing cryptsetup
Date: Mon, 18 Sep 2023 07:07:47 +0000
Message-ID: <253418.c1722857401@nixpkgs.nixlore.dev>
In-Reply-To: <253418@nixpkgs.nixlore.dev>
References: <253418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253418#issuecomment-1722857401
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have filed a PR to just patch the kernels to revert the offending commit. It seems to have restored the 6.1 series to booting properly, at least. The rest of them I will set building overnight on my fast machine and test later.
