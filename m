From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slweb: init at 0.5
Date: Sat, 10 Dec 2022 12:17:26 +0000
Message-ID: <205314.c1345252565@nixpkgs.nixlore.dev>
In-Reply-To: <205314@nixpkgs.nixlore.dev>
References: <205314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205314#issuecomment-1345252565
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In case you haven't noticed, one of ofborg's checks failed: slweb.passthru.tests on x86_64-darwin
> 
> Indeed. However, I do not own a mac and I do not really know what I should do... Any idea ?

I think setting platforms to `platforms.linux` for now should sort it. (I'm not sure of the pros and cons of that vs setting `broken = stdenv.isDarwin;`)
