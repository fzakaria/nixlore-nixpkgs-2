From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builds.sr.ht doesn't work
Date: Mon, 07 Jun 2021 19:37:55 +0000
Message-ID: <126111.c856203847@nixpkgs.nixlore.dev>
In-Reply-To: <126111@nixpkgs.nixlore.dev>
References: <126111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126111#issuecomment-856203847
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve noticed this too. Running buildsrht-initdb fixes it, not sure why sometimes it doesn’t run or if it’s due to a change, or some race condition.
