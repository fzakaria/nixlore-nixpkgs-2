From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Sun, 24 Sep 2023 17:24:22 +0000
Message-ID: <222142.c1732624847@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#issuecomment-1732624847
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @apfelkuchen6 Thank you very much for your work here! Do you know already whether it will be this PR or the multi-version alternative #236382 ?

I am afraid I am pushing back all 2023-related changes until we complete the big TeX Live refactor, but my impression so far is that we _will_ have multiple TeX Live's by 23.11 – the frozen one as default, and for use within Nixpkgs, and the (monthly?) snapshot for general use. If only because having multiple versions forces us to make `texlive` easy to override.
