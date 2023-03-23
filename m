From: "TyberiusPrime" <TyberiusPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: multiple version support
Date: Thu, 23 Mar 2023 07:25:03 +0000
Message-ID: <222423.c1480711924@nixpkgs.nixlore.dev>
In-Reply-To: <222423@nixpkgs.nixlore.dev>
References: <222423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222423#issuecomment-1480711924
X-GitHub-Login: TyberiusPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to keep in mind is that R packages are highly R-version depended - you can't reliably run a given R package version on multiple (major) R versions, as jbedo alluded.

My [nixR](https://github.com/TyberiusPrime/nixR) deals with this by 'snapshotting' on bioconductor release / end of release dates. (I tried for 'every day', but that quickly get's out of hand with the runtime required to just test if everything builds).
