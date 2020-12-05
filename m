From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] slurm: 19.05.7.1 -> 19.05.8.1
Date: Sat, 05 Dec 2020 19:29:18 +0000
Message-ID: <105995.c739350123@nixpkgs.nixlore.dev>
In-Reply-To: <105995@nixpkgs.nixlore.dev>
References: <105995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105995#issuecomment-739350123
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually disagree with that interpretation of EOL (or is there an RFC that says "one must not do back ports beyond EOL"?). Even though 20.03 has been announced to be retired end of November it is still shown as active on https://status.nixos.org/. From my experience people push back ports even beyond the EOL date to address critical security issues. Slurm is commonly used on HPC cluster. These systems have usually some inertia when it comes to upgrades.
