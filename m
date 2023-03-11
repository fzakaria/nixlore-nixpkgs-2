From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fabs: new package
Date: Sat, 11 Mar 2023 20:37:55 +0000
Message-ID: <220370.c1465011463@nixpkgs.nixlore.dev>
In-Reply-To: <220370@nixpkgs.nixlore.dev>
References: <220370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220370#issuecomment-1465011463
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you should - at least in this particular case.
Without it, Ofborg and Hydra will try to evaluate and fail, generating a spurious entry for the future Zero Hydra Failures event :)

I believe setting `meta.badPlatforms` is sufficient.
