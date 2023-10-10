From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: default to speech synthesis enabled
Date: Tue, 10 Oct 2023 08:55:12 +0000
Message-ID: <259534.c1754752938@nixpkgs.nixlore.dev>
In-Reply-To: <259534@nixpkgs.nixlore.dev>
References: <259534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259534#issuecomment-1754752938
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this PR. However, could we have a closure size delta? Is this PR indeed increasing the closure size by ~0.7G as @vcunat [suggested](https://github.com/NixOS/nixpkgs/issues/248179#issuecomment-1704712177)?
A quick `nix path-info -rsS nixpkgs#speechd | sort -n -k2` points to ~644M for `mbrola-voices`:
```
/nix/store/qvq40jin7j7j6fpravnq04f4gj4vqmib-mbrola-voices-3.3            	  675956120	  675956120
```
