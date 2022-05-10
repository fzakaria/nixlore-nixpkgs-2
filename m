From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: add some key reverse dependencies to passthru.tests
Date: Tue, 10 May 2022 15:17:43 +0000
Message-ID: <168921.c1122533016@nixpkgs.nixlore.dev>
In-Reply-To: <168921@nixpkgs.nixlore.dev>
References: <168921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168921#issuecomment-1122533016
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`CryptOpenSSLRandom` should be marked as broken on aarch64-darwin since it doesn't build there so the ci won't fail
