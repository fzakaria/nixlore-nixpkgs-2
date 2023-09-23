From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: add goPlatform for Go packages
Date: Sat, 23 Sep 2023 00:35:15 +0000
Message-ID: <256761.c1732149173@nixpkgs.nixlore.dev>
In-Reply-To: <256761@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761#issuecomment-1732149173
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW goPlatform name may be too verbose (`hostPlatform.goPlatform.*`), I’m more in favor of `hostPlatform.go.*`, but I’d like to delay the rename until I address review comments (if any) because *grep*ping for goPlatform is easier 😅
