From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.texinfoInteractive: fix build
Date: Mon, 03 Oct 2022 08:39:52 +0000
Message-ID: <193919.c1265118446@nixpkgs.nixlore.dev>
In-Reply-To: <193919@nixpkgs.nixlore.dev>
References: <193919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193919#issuecomment-1265118446
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to change `checkFlagsArray` to `checkFlags`, otherwise it being `[]` breaks the build
