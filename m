From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: msmtp: msmtpq broken on darwin (ping)
Date: Mon, 21 Nov 2022 09:00:02 +0000
Message-ID: <195532.c1321720201@nixpkgs.nixlore.dev>
In-Reply-To: <195532@nixpkgs.nixlore.dev>
References: <195532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195532#issuecomment-1321720201
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed upstream, but in the mean-time we can fake it on linux (since we need the suid wrapper) or otherwise use ping from inetutils on darwin.

Do you feel like doing a PR? I don't have any readily available machine running mac for testing.
