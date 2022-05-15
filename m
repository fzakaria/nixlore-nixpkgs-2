From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add exec, eachSystem, mkApp functions
Date: Sun, 15 May 2022 04:57:35 +0000
Message-ID: <173006.c1126860505@nixpkgs.nixlore.dev>
In-Reply-To: <173006@nixpkgs.nixlore.dev>
References: <173006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173006#issuecomment-1126860505
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very :-1:  on merging _anything_ related to Flakes in the `lib` namespace.

Flakes are still an _experimental_ feature. Merging anything related to them in `lib` only serves to ossify the current interface which still isn't standardised.
