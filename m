From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt5.qtbase
Date: Wed, 26 Apr 2023 19:17:13 +0000
Message-ID: <228371.c1523922809@nixpkgs.nixlore.dev>
In-Reply-To: <228371@nixpkgs.nixlore.dev>
References: <228371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228371#issuecomment-1523922809
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: the actual fatal error is 

https://gist.github.com/Fuzen-py/582e3192a0a3183f95b744ea0fdcab6a#file-qtbase-5_15_8-log-L2026

Removing the ANSI escapes:

> global/qfloat16_f16c.c:52:6: error: redefinition of void qFloatToFloat16_fast(quint16*, const float*, qsizetype)
