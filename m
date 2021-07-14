From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: update stackage and hackage
Date: Wed, 14 Jul 2021 19:35:02 +0000
Message-ID: <129606.c880155488@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-880155488
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like the cedille failure may have been caused by the Agda update from 2.6.1.3 to 2.6.2, so cc @turion who I know works on agda. Likely another patch is required. I wonder if any other agda packages may be affected?

Cedille seems not to be upwards compatible to Agda 2.6.2. I think this should be reported and fixed upstream.
