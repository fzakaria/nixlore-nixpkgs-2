From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pyexcel-xls: 0.6.2 -> 0.7.0
Date: Fri, 08 Oct 2021 15:48:49 +0000
Message-ID: <140973.r775171791@nixpkgs.nixlore.dev>
In-Reply-To: <140973@nixpkgs.nixlore.dev>
References: <140973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140973#pullrequestreview-775171791
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Removes xlrd pinning to make it work on Python 3.9 but xlrd does not support XLSX files so you need to use pyexcel-xlsx:

https://github.com/pyexcel/pyexcel-xls/compare/v0.6.2...v0.7.0

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
