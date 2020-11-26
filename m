From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: fix PDF manpage building with -Tpdf/gropdf
Date: Thu, 26 Nov 2020 18:54:23 +0000
Message-ID: <101866.c734442986@nixpkgs.nixlore.dev>
In-Reply-To: <101866@nixpkgs.nixlore.dev>
References: <101866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101866#issuecomment-734442986
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had this issue; I've tried to build groff with this patch locally to fix it, but it seems like there's no www.tmac in the tarball? (`substitute(): ERROR: file 'tmac/www.tmac' does not exist`) Changed it to www.tmac.in, seems to build.
