From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fira-code: don't use variable font
Date: Mon, 17 May 2021 09:17:11 +0000
Message-ID: <123220.c842164156@nixpkgs.nixlore.dev>
In-Reply-To: <123220@nixpkgs.nixlore.dev>
References: <123220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123220#issuecomment-842164156
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The non-variable ttfs are 1.8 MB combined while the variable one is only 260 KB.

That's a stark difference indeed.



> It looks to me the real issue lies in luaotfload. luaotfload isn't properly matching the font family name, so it is falling back to finding the font by filename instead.

Do you have an idea how to fix that? As a workaround, can we maybe change the filename from `FiraCode-VF.ttf` to `FiraCode.ttf`?
