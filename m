From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nodejs fix darwin build
Date: Wed, 04 Aug 2021 15:42:57 +0000
Message-ID: <132543.c892765911@nixpkgs.nixlore.dev>
In-Reply-To: <132543@nixpkgs.nixlore.dev>
References: <132543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132543#issuecomment-892765911
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * try to patch source to just remove that include (without really knowing the consequences).

Could be as easy as reverting https://github.com/v8/v8/commit/e5b4a5ede31adbab00287822d6975531d9be4515
