From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: fix with openssl 3
Date: Wed, 21 Sep 2022 16:05:57 +0000
Message-ID: <191494.c1253919384@nixpkgs.nixlore.dev>
In-Reply-To: <191494@nixpkgs.nixlore.dev>
References: <191494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191494#issuecomment-1253919384
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just saw that [v4.3.0](https://github.com/Chocobozzz/PeerTube/releases/tag/v4.3.0) was released. It also includes an update of `babel-loader`, which might remove the need for `--openssl-legacy-provider`. However, it is still affected by https://github.com/Chocobozzz/PeerTube/issues/5263.
