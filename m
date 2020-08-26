From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/95] Fix cycle detected in Darwin->Linux cross GCC
Date: Wed, 26 Aug 2020 21:34:14 +0000
Message-ID: <96404.c681135944@nixpkgs.nixlore.dev>
In-Reply-To: <96404@nixpkgs.nixlore.dev>
References: <96404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96404#issuecomment-681135944
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you want changes from master to be pushed to staging, generally you push them first to staging-next, then push staging-next into staging

EDIT: if you want the changes from staging to be in master, then you push it to staging-next, do some stabilization, and let hydra build up the cache, then merge into master
