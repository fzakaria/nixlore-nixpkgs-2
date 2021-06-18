From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpython: enable conservative performance improvement that doesn't harm reproducibility
Date: Fri, 18 Jun 2021 14:18:00 +0000
Message-ID: <124416.c864073075@nixpkgs.nixlore.dev>
In-Reply-To: <124416@nixpkgs.nixlore.dev>
References: <124416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124416#issuecomment-864073075
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picked on top of 43362bd872ee56f7c3c391e84d7bfaf900de7f93 on both machines. The idea was to check whether the output is reproducible between two aarch64 hosts.

Please check if it is reproducible by using `--check`.
