From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offpunk: init at 1.4
Date: Tue, 05 Jul 2022 06:04:00 +0000
Message-ID: <179888.c1174651601@nixpkgs.nixlore.dev>
In-Reply-To: <179888@nixpkgs.nixlore.dev>
References: <179888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179888#issuecomment-1174651601
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a bit strange to me not to use the Python packaging framework from Nixpkgs.

I agree and I initially tried to use the Python packaging framework. But offpunk comes with one Python file only and no framework configuration. It was easier to bypass the framework than to use it and disable the automatic stuff that weren't compatible. My lack of understanding of Python packaging also played a big role in this decision :-).
