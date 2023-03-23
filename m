From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages_8_{5,6}: drop
Date: Thu, 23 Mar 2023 11:37:09 +0000
Message-ID: <222692.c1481034020@nixpkgs.nixlore.dev>
In-Reply-To: <222692@nixpkgs.nixlore.dev>
References: <222692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222692#issuecomment-1481034020
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have evidence of this “burden”?

105 matches of `"8.5"` and 152 matches of `"8.6"` under `pkgs/development/coq-modules/`. A lot of packages could be made less conditional after this PR (but surely will stay conditional, since we still have 10+ versions of Coq).
