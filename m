From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: ignore maintainers without email
Date: Mon, 30 Jan 2023 10:38:29 +0000
Message-ID: <213473.c1408383017@nixpkgs.nixlore.dev>
In-Reply-To: <213473@nixpkgs.nixlore.dev>
References: <213473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213473#issuecomment-1408383017
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra job status info only contains user emails (not GitHub handles).

Would be nice to fix that in Hydra.

Or just cut out the middle man and construct the mapping "job name → GitHub handle" from nixpkgs directly?
