From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/go: Document respected attributes better
Date: Sat, 12 Sep 2020 20:30:15 +0000
Message-ID: <97856.c691542805@nixpkgs.nixlore.dev>
In-Reply-To: <97856@nixpkgs.nixlore.dev>
References: <97856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97856#issuecomment-691542805
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having two ways of setting these is confusing. I don't see that this is needed. Also this would mean `buildGoModule` handles `ldflags` differently from `buildGoPackage`.
