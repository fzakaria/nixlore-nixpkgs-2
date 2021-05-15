From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Sat, 15 May 2021 07:36:02 +0000
Message-ID: <121546.c841616179@nixpkgs.nixlore.dev>
In-Reply-To: <121546@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#issuecomment-841616179
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About ICU -> The old versions required the builtin version to be used otherwise there were binary compatibility issues with windows database files or so. Too much time has passed. I actually never used Firebird in production. We just ran some tests.That's why I added the package long long time ago if I recall correctly.
