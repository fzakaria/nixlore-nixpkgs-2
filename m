From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Steam native remove
Date: Fri, 04 Mar 2022 23:56:21 +0000
Message-ID: <161997.c1059611980@nixpkgs.nixlore.dev>
In-Reply-To: <161997@nixpkgs.nixlore.dev>
References: <161997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161997#issuecomment-1059611980
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's at `/var/opt/games` but that's not it. The Steam from the parent commit can find it just fine and nothing changed about the mounting logic. 

I found the culprit: `networkmanager098`

Why tf would that interfere with Steam finding its library?! What is it even there for?
