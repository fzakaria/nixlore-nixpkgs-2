From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops-1.7: no longer builds on master and 21.05
Date: Wed, 30 Jun 2021 21:21:18 +0000
Message-ID: <127423.c871736329@nixpkgs.nixlore.dev>
In-Reply-To: <127423@nixpkgs.nixlore.dev>
References: <127423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127423#issuecomment-871736329
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the last version of certifi that seems to support Python 2 is 2020.04.05.1 
Pinning that one for nixops-1.7 would be ugly, as it is an indirect dependency through boto and requests.
This might be a reasonable solution for 21.05, though.
Until then, the best advice might be to either use  nixops-1.7 from an older channel or switch to nixops-unstable/2.0.0-pre
