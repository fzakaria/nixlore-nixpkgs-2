From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Mon, 03 Jan 2022 19:30:06 +0000
Message-ID: <153364.c1004308167@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004308167
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converting it to draft since I did some more testing and it looks very broken:
- I can load a file directly via CLI, e.g. `pinta ~/filename.png`, however while the image opens (I can see the layers), the image itself doesn't show and I can't edit it
- Missing `Adjustments` and `Effects` in menus
