From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPluginsUpdater doesn't work outside nixpkgs
Date: Tue, 10 Oct 2023 15:22:51 +0000
Message-ID: <260227.c1755681449@nixpkgs.nixlore.dev>
In-Reply-To: <260227@nixpkgs.nixlore.dev>
References: <260227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260227#issuecomment-1755681449
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will add it to the example but the error you had was bad UX. Also at this point it shouldn't need any nixpkgs ? 
I think what happens is that the script tries to read the checksums from existing plugins in nixpkgs to fillup its cache. Maybe it could disable the cache instead
