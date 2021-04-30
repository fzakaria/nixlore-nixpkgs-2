From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] backblaze-b2: 2.1.0 -> 2.4.0
Date: Fri, 30 Apr 2021 12:53:46 +0000
Message-ID: <121250.c830074271@nixpkgs.nixlore.dev>
In-Reply-To: <121250@nixpkgs.nixlore.dev>
References: <121250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121250#issuecomment-830074271
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should work now. Can you try it @starcraft66?

I used packaged `setuptools_acm`and it works fine (upstream doesn't like it, because it does not work will all Python versions, but that's not our case). The same strategy did not work for `arrow` however as `backblaze-b2`'s tests start failing when provided with packaged `arrow` version.
