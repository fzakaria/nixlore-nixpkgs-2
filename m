From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: fix firefox
Date: Wed, 19 Apr 2023 15:30:45 +0000
Message-ID: <197899.c1514942039@nixpkgs.nixlore.dev>
In-Reply-To: <197899@nixpkgs.nixlore.dev>
References: <197899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197899#issuecomment-1514942039
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

playwright patches browsers to be able  to work. Their team makes these patched browsers available on azure. Currently we use nixpkgs' browsers without patches which seems ok for chromium (I was not able to test but I suppose advanced scenarios fail without patches, otherwise what's the point of these patches xD) but from what I read unpatched firefox completely breaks with playwright. 
What I am suggesting is you update this PR but after https://github.com/NixOS/nixpkgs/pull/223382 the content you are interested in has moved quite a bit + firefox support was removed. So might be faster to start from scratch. If you are not interested in this, np let's close ;)
