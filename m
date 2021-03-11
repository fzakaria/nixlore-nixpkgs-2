From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [20.09] nixUnstable: 2.4pre20201205_a5d85d0 -> 2.4pre20210308_1c0e3e4, hydra-unstable: 2020-10-20 -> 2021-03-10
Date: Thu, 11 Mar 2021 15:26:07 +0000
Message-ID: <115947.r609887754@nixpkgs.nixlore.dev>
In-Reply-To: <115947@nixpkgs.nixlore.dev>
References: <115947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115947#pullrequestreview-609887754
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lowdown-related changes look good to me, the breaking changes in 0.8.0 are as follows:

* Library API changes for functions that may fail due to allocation errors. This is what `nixUnstable` actually needs and fine since no other package currently depends on lowdown as a library
* The `--nroff-hardwrap` option got removed. This is most likely a breakage fine to backport since it is reasonably obscure.
