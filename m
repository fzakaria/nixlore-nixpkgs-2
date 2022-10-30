From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: junction window is slow
Date: Sun, 30 Oct 2022 10:23:16 +0000
Message-ID: <197908.c1296202786@nixpkgs.nixlore.dev>
In-Reply-To: <197908@nixpkgs.nixlore.dev>
References: <197908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197908#issuecomment-1296202786
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's actually caused by setting `WEBKIT_DISABLE_COMPOSITING_MODE` to 1, a workaround to https://github.com/NixOS/nixpkgs/issues/32580
