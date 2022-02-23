From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backend: deprecate phases
Date: Wed, 23 Feb 2022 17:00:05 +0000
Message-ID: <161548.c1048999801@nixpkgs.nixlore.dev>
In-Reply-To: <161548@nixpkgs.nixlore.dev>
References: <161548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161548#issuecomment-1048999801
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if we drop `phases = [ ...` we would have to add at least the line `dontUnpack = true;`. maybe more.
Do you prefer this? I personally prefer it the current simple way of running only the commands.
