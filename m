From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tl-expected: 2019-11-11 -> 2023-02-15
Date: Thu, 16 Feb 2023 08:57:50 +0000
Message-ID: <216551.c1432736018@nixpkgs.nixlore.dev>
In-Reply-To: <216551@nixpkgs.nixlore.dev>
References: <216551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216551#issuecomment-1432736018
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao tg_owt doesn't use tl-expected, it's kotatogram itself (just like tdesktop). And removing tl-expected from buildInputs should be enough, it will fallback to the bundled copy.

If it's a fail due to tl-expected of course...
