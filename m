From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra.nixos.org nixpkgs/nixos jobs coordination
Date: Thu, 25 Mar 2021 23:26:15 +0000
Message-ID: <117495.c807718941@nixpkgs.nixlore.dev>
In-Reply-To: <117495@nixpkgs.nixlore.dev>
References: <117495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117495#issuecomment-807718941
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Bump to front" only works when new jobs are to be dispatched iirc :/ I usually bump the jobs to front and restart the queue runner to force it to redispatch all jobs (with the correct order this time). Kills all builds but yeah…
