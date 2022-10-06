From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-boot: ROCK64 RAM init improvements
Date: Thu, 06 Oct 2022 21:54:15 +0000
Message-ID: <191538.c1270737743@nixpkgs.nixlore.dev>
In-Reply-To: <191538@nixpkgs.nixlore.dev>
References: <191538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191538#issuecomment-1270737743
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 Please retest this, I figured out that the patch hook for the reduced-clock version applied too late. Before I PRed this, I used a patch which applied earlier and it worked.
