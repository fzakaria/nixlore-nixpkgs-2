From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] linux: Enable BPF_UNPRIV_DEFAULT_OFF in 5.15
Date: Mon, 21 Mar 2022 15:15:57 +0000
Message-ID: <165122.c1074026962@nixpkgs.nixlore.dev>
In-Reply-To: <165122@nixpkgs.nixlore.dev>
References: <165122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165122#issuecomment-1074026962
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build linuxPackages_latest.kernel
@ofborg test latestKernel.login

Meh, of course latest is 5.16 right now.
