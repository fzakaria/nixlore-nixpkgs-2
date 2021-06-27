From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home Assistant NixOS test fails
Date: Sun, 27 Jun 2021 15:53:17 +0000
Message-ID: <128327.c869185123@nixpkgs.nixlore.dev>
In-Reply-To: <128327@nixpkgs.nixlore.dev>
References: <128327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128327#issuecomment-869185123
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They don't mention it in their core requirements.txt though, annoying. They do reference pip though, so why not setuptools? 

https://github.com/home-assistant/core/blob/dev/requirements.txt#L17

Our pip package imports `setuptools` and then continues not using it.
