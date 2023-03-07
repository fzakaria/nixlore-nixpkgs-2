From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stacer: init at 1.1.0
Date: Tue, 07 Mar 2023 11:59:41 +0000
Message-ID: <188986.c1458042321@nixpkgs.nixlore.dev>
In-Reply-To: <188986@nixpkgs.nixlore.dev>
References: <188986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188986#issuecomment-1458042321
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built stacer from this branch and it built successfully.
I use stacer mostly for the System Cleaner tab.
It successfully cleaned 10Go of Application Logs and Application cache.
It seems Crash Report option does not find the items in /var/lib/systemd/coredump, where I had 5 additional Go of dumps, but that is probably stacer's normal behaviour. This PR seems fine to me, with the proposed modifications.

@dit7ya, are you around?
