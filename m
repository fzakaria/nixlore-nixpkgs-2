From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: init at 2006
Date: Mon, 31 Aug 2020 21:14:59 +0000
Message-ID: <96849.c684044211@nixpkgs.nixlore.dev>
In-Reply-To: <96849@nixpkgs.nixlore.dev>
References: <96849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96849#issuecomment-684044211
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same issue when connecting to that server, and my system is running off this branch right now.
Looks like in that case it's trying to launch firefox to handle authentication and firefox doesn't have what it needs inside the FhsUserEnv... I could just add firefox as a dependency, but I'm not sure if running firefox in there will cause trouble (primarily what happens if someone starts using that copy of firefox without knowing it was launched weird). I will give this issue a good look when I get a minute.
