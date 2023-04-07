From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: fetch patch from a specific commit
Date: Fri, 07 Apr 2023 07:14:21 +0000
Message-ID: <225109.c1500013364@nixpkgs.nixlore.dev>
In-Reply-To: <225109@nixpkgs.nixlore.dev>
References: <225109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225109#issuecomment-1500013364
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> merge_requests has changed

I can get the original hash with `fetchurl`, I imagine the original hash is obtained in a wrong way (e.g. nix-prefetch-url) since the MR has been merged 3 monthes ago and its hash shouldn't change by using `fetchpatch`. @Kranzes 

This PR LGTM though.

@ofborg build vlc
