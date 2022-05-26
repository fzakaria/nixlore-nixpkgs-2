From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 2.5.0 -> 2.5.1
Date: Thu, 26 May 2022 20:41:07 +0000
Message-ID: <174757.c1139016564@nixpkgs.nixlore.dev>
In-Reply-To: <174757@nixpkgs.nixlore.dev>
References: <174757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174757#issuecomment-1139016564
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked this PR onto `master` as of 2022-Apr-24 on aarch64-linux and built it with `{ withPdfReader = false; withMediaPlayback = false; }`.  Started up qutebrowser (on sway) and things seemed to work fine.  So you can probably tick "Built on platform(s): aarch64-linux".

I hadn't been using qutebrowser on my aarch64 laptop very much because there used to be a big performance gap between firefox and qutebrowser on Mali GPUs.  It appears that gap has narrowed very significantly; I will probably switch back.  I've always preferred qutebrowser on my workstations.
