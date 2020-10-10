From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager-qt: Add patch to rename variables
Date: Sat, 10 Oct 2020 19:48:19 +0000
Message-ID: <99383.c706602071@nixpkgs.nixlore.dev>
In-Reply-To: <99383@nixpkgs.nixlore.dev>
References: <99383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99383#issuecomment-706602071
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the issue when cherry-picking the change on top of the current release-20.09.
The change seems to work fine on master (at least when using the build output from master on my 20.03 system).

I will try to track down the difference in 20.09 and master but that might take me a while.
