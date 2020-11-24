From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run can't run appimages containing /bin/sh
Date: Tue, 24 Nov 2020 12:40:23 +0000
Message-ID: <101137.c732948988@nixpkgs.nixlore.dev>
In-Reply-To: <101137@nixpkgs.nixlore.dev>
References: <101137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101137#issuecomment-732948988
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh the problem is fixed by exporting LANG=C
