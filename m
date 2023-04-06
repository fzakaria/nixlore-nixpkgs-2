From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apptainer Cannot open pixbuf loader module file
Date: Thu, 06 Apr 2023 15:55:59 +0000
Message-ID: <224828.c1499288488@nixpkgs.nixlore.dev>
In-Reply-To: <224828@nixpkgs.nixlore.dev>
References: <224828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224828#issuecomment-1499288488
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for helping me to fix this problem.
And I don't why I have a `GDK_PIXBUF_MODULE_FILE` env and I have to unset this env and then set `XDG_DATA_DIRS` this works now.
