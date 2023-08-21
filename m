From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: Add a NIX_LD_SO_CACHE environment variable to glibc
Date: Mon, 21 Aug 2023 22:14:10 +0000
Message-ID: <248777.c1687118687@nixpkgs.nixlore.dev>
In-Reply-To: <248777@nixpkgs.nixlore.dev>
References: <248777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1687118687
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello there, please ensure you read the CONTRIBUTING guide, this is a change touching glibc, therefore mass rebuilding, therefore it should target *at least* staging, please **read** the CONTRIBUTING guide on how to perform retargeting.

On the changes themselves, I am not so sure about the triviality of adding a new environment variable, this makes us diverge from vanilla glibc, while it's true, it fixes a pain point, any new attempt should take into account the **previous attempts** at this, e.g. `NIX_LD_LIBRARY_PATH`, etc. (please look for the PRs, I don't have the number in mind).

Furthermore, I am not sure how this interacts with https://github.com/NixOS/nixpkgs/pull/207893 which is clearly a change that benefits a larger number of folks.

Either case, I don't feel good about this PR without having enough of our expert matter looking into it, I will add them as reviewers, please understand that it may take some time to proceed regarding this.
