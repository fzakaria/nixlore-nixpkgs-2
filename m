From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix segfaults on ppc64
Date: Wed, 25 Nov 2020 23:50:51 +0000
Message-ID: <101315.c733995295@nixpkgs.nixlore.dev>
In-Reply-To: <101315@nixpkgs.nixlore.dev>
References: <101315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101315#issuecomment-733995295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bump - any more thoughts on this? I still think applying the patch on all platforms is the most robust solution, but I'd settle for applying on ppc64 only if that's what it takes for this to land.

The patch most likely can't cause issues on other platforms cause they don't use the file. The current way is fine with me.
