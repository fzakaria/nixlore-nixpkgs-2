From: "kephas" <kephas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: factor is not runnable
Date: Mon, 23 May 2022 23:26:48 +0000
Message-ID: <136400.c1135234001@nixpkgs.nixlore.dev>
In-Reply-To: <136400@nixpkgs.nixlore.dev>
References: <136400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136400#issuecomment-1135234001
X-GitHub-Login: kephas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm reading [the code](https://github.com/guibou/nixGL/blob/main/nixGL.nix#L138-L141) right, it's basically putting the DRI libraries in `$LD_LIBRARY_PATH`.
