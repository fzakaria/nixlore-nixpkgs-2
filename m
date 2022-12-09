From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backport action triggered when 8.has: port to stable tag is added
Date: Fri, 09 Dec 2022 18:27:06 +0000
Message-ID: <199556.c1344625884@nixpkgs.nixlore.dev>
In-Reply-To: <199556@nixpkgs.nixlore.dev>
References: <199556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199556#issuecomment-1344625884
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I think this is because the backport action is triggered by label changes -- and the `backport release-22.05` label is still attached.
