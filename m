From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.63.1 -> 0.64.1
Date: Sat, 19 Nov 2022 15:29:15 +0000
Message-ID: <200240.c1320908534@nixpkgs.nixlore.dev>
In-Reply-To: <200240@nixpkgs.nixlore.dev>
References: <200240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200240#issuecomment-1320908534
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 2. This should target staging
> 
> Yes, sorry, I suspected as much but lost track of this PR before ofborg reported on the number of rebuilds. Is there a way to count rebuilds without waiting for ofborg?

I think it's the command listed [here](https://github.com/NixOS/ofborg#running-meta-checks-locally) but you should expect it uses a lot of RAM and time so IMO it's not worth it.
 
> > 3. Any idea why does the ` ofborg-eval-lib-tests`  CI check fails?
> 
> No - hmm, seems OK now that you retargeted to ` staging` ?

Yes it does :), only the `x86_64-darwin` build is failing, not due to the `meson` update I think.
