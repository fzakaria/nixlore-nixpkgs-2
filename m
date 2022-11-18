From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] electron: remove eol releases
Date: Fri, 18 Nov 2022 16:12:59 +0000
Message-ID: <201768.c1320232796@nixpkgs.nixlore.dev>
In-Reply-To: <201768@nixpkgs.nixlore.dev>
References: <201768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201768#issuecomment-1320232796
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we maybe just remove them instead?

I am against removing the packages unless they are broken for long time.

I am not even sure it's good idea to remove packages that use old (unsuppored) builds of Electron. In such cases, there is an error one has to override, so we are gaining very little, while losing quite a lot, when removing these.
