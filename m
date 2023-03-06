From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim, libuv: add debug output
Date: Mon, 06 Mar 2023 19:18:14 +0000
Message-ID: <219400.c1456810026@nixpkgs.nixlore.dev>
In-Reply-To: <219400@nixpkgs.nixlore.dev>
References: <219400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219400#issuecomment-1456810026
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did you set up the debuginfo with the NIX_DEBUG_INFO_DIRS env var or https://github.com/symphorien/nixseparatedebuginfod ? you should get a file name and line instead of the path of the .so file.
