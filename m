From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] electron: remove eol releases
Date: Fri, 18 Nov 2022 15:13:11 +0000
Message-ID: <201768.c1320158496@nixpkgs.nixlore.dev>
In-Reply-To: <201768@nixpkgs.nixlore.dev>
References: <201768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201768#issuecomment-1320158496
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are not supposed to use `electron` as a dependency. This might break on the next Electron update. Always use `electron_X` where X is the latest version you confirmed it works.
