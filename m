From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscan2pdf: disable failing test
Date: Thu, 20 Apr 2023 13:40:29 +0000
Message-ID: <227241.c1516349896@nixpkgs.nixlore.dev>
In-Reply-To: <227241@nixpkgs.nixlore.dev>
References: <227241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227241#issuecomment-1516349896
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure https://sourceforge.net/p/gscan2pdf/bugs/418/

It seems to me the culprit is the update of imagemagick to 7.1.1.7 in f63627aaafb38eda3ab70404478495baa9c969e9

When I revert the update, `gscan2pdf` builds fine
