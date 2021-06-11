From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Firefox_shows_public_certificate_authorities_as_=E2=80=9Cno?= =?utf-8?q?t_recognized_by_Mozilla=E2=80=9D?=
Date: Fri, 11 Jun 2021 19:03:41 +0000
Message-ID: <126065.c859782153@nixpkgs.nixlore.dev>
In-Reply-To: <126065@nixpkgs.nixlore.dev>
References: <126065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126065#issuecomment-859782153
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with Firefox is solved by simply turning off p11-kit integration, it 100% undoes the change in https://github.com/NixOS/nixpkgs/pull/96763. So, yeah le'ts close this.
