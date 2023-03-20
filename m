From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow: use default patchelf as it got the fixes
Date: Mon, 20 Mar 2023 15:22:50 +0000
Message-ID: <221870.c1476433711@nixpkgs.nixlore.dev>
In-Reply-To: <221870@nixpkgs.nixlore.dev>
References: <221870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221870#issuecomment-1476433711
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think reverting patchelf should not affect this change if we revert to `0.15.0`. AFAIU `tensorflow` needs `0.14+`.
