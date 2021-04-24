From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 101: upx-3.96: 1 advisory [6.6]
Date: Sat, 24 Apr 2021 10:10:29 +0000
Message-ID: <120428.c826069478@nixpkgs.nixlore.dev>
In-Reply-To: <120428@nixpkgs.nixlore.dev>
References: <120428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120428#issuecomment-826069478
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing commit: https://github.com/upx/upx/commit/3781df9da23840e596d5e9e8493f22666802fe6c

The fix isn't in a new release yet. I wouldn't consider this bug as critical as it can "only" cause a Denial of Service. IMO wait for upstream is the way to go.
