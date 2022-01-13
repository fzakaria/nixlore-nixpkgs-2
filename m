From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: update musl patches
Date: Thu, 13 Jan 2022 20:00:16 +0000
Message-ID: <141970.c1012462934@nixpkgs.nixlore.dev>
In-Reply-To: <141970@nixpkgs.nixlore.dev>
References: <141970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141970#issuecomment-1012462934
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was too slow to review this. musl support is fine but I wasn't too keen on this change as I don't know if anyone even tries to upstream those patches. With the latest Mesa update (https://github.com/NixOS/nixpkgs/pull/154926) the first patch started to break and my motivation of maintaining out-of-tree patches is rather low.

@yu-re-ka could you have a look if anyone is upstreaming those patches and contact the authors if necessary? Otherwise I might (have to) resort to dropping them at some point.
