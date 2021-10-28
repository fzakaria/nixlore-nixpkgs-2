From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zopfli: 0.1.8 -> 0.1.9
Date: Thu, 28 Oct 2021 17:32:26 +0000
Message-ID: <142221.c954055098@nixpkgs.nixlore.dev>
In-Reply-To: <142221@nixpkgs.nixlore.dev>
References: <142221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142221#issuecomment-954055098
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be nice if you could squash the third commit into the first.

Done.

> Also we can target master here.

I would prefer staging, since this causes not many, but very expensive rebuilds (like `libreoffice`…) and I'm aiming to merge #140650 into `staging` as well soon, so we'd rebuild those packages only once ideally.
