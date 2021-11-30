From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Tue, 30 Nov 2021 14:41:19 +0000
Message-ID: <144253.c982700069@nixpkgs.nixlore.dev>
In-Reply-To: <144253@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#issuecomment-982700069
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm this is similar to [this](https://github.com/NixOS/nixpkgs/pull/144253#pullrequestreview-803917750) problem. Neither my machines, nor ofBorg had problems with those. The number of open files can unfortunately not be increased from within the job, but is a kernel setting. Interestingly they all fail by the NWChem parser: `File "/build/source/pyscf/gto/basis/parse_nwchem.py", line 219, in search_seg`

I will take a look if I can spot something there.
