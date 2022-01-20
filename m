From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-cjk: add missing serif font
Date: Thu, 20 Jan 2022 00:11:16 +0000
Message-ID: <145767.c1016986271@nixpkgs.nixlore.dev>
In-Reply-To: <145767@nixpkgs.nixlore.dev>
References: <145767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145767#issuecomment-1016986271
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick search leads me to this: https://forum.qt.io/topic/128874/variable-font-support . Appears that Qt has no support for variable fonts at all, and maybe we should stick to non-variable fonts. Reverting this pr does fix the problem.
