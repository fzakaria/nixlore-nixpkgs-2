From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update vscode and vscode ms-python.python extension
Date: Sat, 06 Feb 2021 23:16:22 +0000
Message-ID: <112183.c774558073@nixpkgs.nixlore.dev>
In-Reply-To: <112183@nixpkgs.nixlore.dev>
References: <112183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112183#issuecomment-774558073
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ms-python.python` does not require `ms-toolsai.jupyter` if I remember correctly, jupyter support was just extracted to a standalone extension.

I'm not sure where `--enable-proposed-api jupyter` comes from but [Python] jupyter support has been fine with the extension versions I use locally (unless using the insiders vscode is making a difference).
