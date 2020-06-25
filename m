From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskonaut: init at 0.3.0
Date: Thu, 25 Jun 2020 18:59:39 +0000
Message-ID: <91460.c649760519@nixpkgs.nixlore.dev>
In-Reply-To: <91460@nixpkgs.nixlore.dev>
References: <91460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91460#issuecomment-649760519
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hrm, tests still seem to fail.
> 
> > @danieldk any thoughts on what I might have missed?
> 
> 
> 
> They still fail, because diskonaut reports incorrect file sizes on some filesystems. I have filed an upstream bug:
> 
> 
> 
> https://github.com/imsnif/diskonaut/issues/50

Thanks!

I’ll just skip those specific tests for now, then?
