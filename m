From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix herbstluftwm session command with other desktop managers
Date: Thu, 21 Sep 2023 22:39:08 +0000
Message-ID: <237364.c1730439223@nixpkgs.nixlore.dev>
In-Reply-To: <237364@nixpkgs.nixlore.dev>
References: <237364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237364#issuecomment-1730439223
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I made a mistake here. This change allows using herbstluftwm with xfce, but it breaks the standalone usage of herbstluftwm, because the xsession script quits immediately and therefore also kills the herbstluftwm background process. How can we support both?
