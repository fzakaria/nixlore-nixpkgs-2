From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.umap-learn: 0.3.10 -> 0.4.5
Date: Wed, 14 Oct 2020 11:12:35 +0000
Message-ID: <100487.c708333817@nixpkgs.nixlore.dev>
In-Reply-To: <100487@nixpkgs.nixlore.dev>
References: <100487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100487#issuecomment-708333817
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you notify upstream of the failures?

I might be wrong here, but it seems like their own CI system is mostly red: https://travis-ci.org/github/lmcinnes/umap/builds

Btw, the plot tests fail mainly because of missing dependencies needed for the plot submodule only (pandas, matplotlib, datashader, holoviews, bokeh, colorcet). But I wasn't sure if I should just add all of them to the package since they are optional? That said, even after adding all dependencies plot tests still fail with some other error.

Let me know how you want me to proceed with this.
