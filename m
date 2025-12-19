From: "yjymosheng" <yjymosheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: prune and improve examples
Date: Fri, 19 Dec 2025 16:16:29 +0000
Message-ID: <139895.c3675648877@nixpkgs.nixlore.dev>
In-Reply-To: <139895@nixpkgs.nixlore.dev>
References: <139895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139895#issuecomment-3675648877
X-GitHub-Login: yjymosheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @roberth , thanks for the detailed explanation!  

>  Perhaps the functions could be harmonized, so that both support copyToRoot and a new symlinkToRoot based on symlinkJoin.


For a short-term improvement, I’m planning to update the examples to use buildEnv / copyToRoot instead of direct contents.  

Would such a change be acceptable for merging, or do you recommend waiting for the interface harmonization you mentioned?
