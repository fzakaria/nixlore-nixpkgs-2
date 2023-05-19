From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysam: 0.20.0 -> 0.21.0
Date: Fri, 19 May 2023 04:06:39 +0000
Message-ID: <232583.c1553966518@nixpkgs.nixlore.dev>
In-Reply-To: <232583@nixpkgs.nixlore.dev>
References: <232583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232583#issuecomment-1553966518
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the changes required to get most non-building packages to function. One of the dependencies of `cnvkit`, namely `pomegranate`, fails to build, and I've fixed that up [here](https://github.com/NixOS/nixpkgs/pull/231118) which allows `cnvkit` to build too. Unfortunately part of that was a breaking change to `pomegranate` and hence was deemed unacceptable for inclusion in 23.05 (the PR being this late).
