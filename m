From: "AberDerBart" <AberDerBart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpdscheduler: init at 1.0.0, nixos/mpdscheduler: init
Date: Tue, 08 Sep 2020 13:30:33 +0000
Message-ID: <96838.c688867129@nixpkgs.nixlore.dev>
In-Reply-To: <96838@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838#issuecomment-688867129
X-GitHub-Login: AberDerBart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I added a test as you suggested (and found a bug on the way - `mpdscheduler` was trying to connect to another host before `network.target` was ready if it was not running on `localhost` (and thus waiting for `mpd`)).

Would you mind to have a look at it (see fa8a642)?
