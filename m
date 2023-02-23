From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] molly-guard: Reduce closure size by stripping unneeded dependeicies
Date: Thu, 23 Feb 2023 10:17:09 +0000
Message-ID: <217740.c1441505003@nixpkgs.nixlore.dev>
In-Reply-To: <217740@nixpkgs.nixlore.dev>
References: <217740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217740#issuecomment-1441505003
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point @NickCao ! I've reworked the PR to extract everything into `source` and go on from there, with that we also don't need to delete the `env-vars`.
