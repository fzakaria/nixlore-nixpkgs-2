From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: 1.8.1 -> 1.9.0
Date: Mon, 30 Nov 2020 07:57:05 +0000
Message-ID: <105377.c735619301@nixpkgs.nixlore.dev>
In-Reply-To: <105377@nixpkgs.nixlore.dev>
References: <105377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105377#issuecomment-735619301
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for double checking but I think in this particular case nixpkgs-review is not necessary. It is only a plugin of openmpi that depends on UCX. I think it sufficient here to check that openmpi works properly. Even though an update of UCX generates a lot of rebuilds it is unlikely that any other package is impacted. 
It is good to know though that openmolcas ran into yet another hash mismatch problem. I will take look at that.
