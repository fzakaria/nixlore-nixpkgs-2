From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NextCloud: No server data generated in nginx config
Date: Wed, 12 Aug 2020 16:34:23 +0000
Message-ID: <95259.c672982311@nixpkgs.nixlore.dev>
In-Reply-To: <95259@nixpkgs.nixlore.dev>
References: <95259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95259#issuecomment-672982311
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very sorry for this regression! I reproduced your problem locally and fixed the issue by reverting 128dbb31cca3ba479396c6b65946e2e6503c0f8d in fddeb7cb73096786de8e59a8502cf3ae523bd694.
