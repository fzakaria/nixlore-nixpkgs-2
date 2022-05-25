From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Package_=E2=80=98python3.9-pyopenssl-22.0.0=E2=80=99_is_mar?= =?utf-8?q?ked_as_broken,_refusing_to_evaluate?=
Date: Wed, 25 May 2022 14:56:09 +0000
Message-ID: <174457.c1137385758@nixpkgs.nixlore.dev>
In-Reply-To: <174457@nixpkgs.nixlore.dev>
References: <174457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174457#issuecomment-1137385758
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyopenssl was marked disabled in #172397 because its callback functionality is incompatible.

It broke installation of .NET on aarch64-darwin. 😕
