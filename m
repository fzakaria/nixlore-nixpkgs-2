From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No Video after Rebuild on unstable
Date: Sat, 20 Mar 2021 03:12:48 +0000
Message-ID: <116619.c803234759@nixpkgs.nixlore.dev>
In-Reply-To: <116619@nixpkgs.nixlore.dev>
References: <116619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116619#issuecomment-803234759
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had black screens on sddm startup; there was a kernel null pointer deref in the logs. I'm using dual graphics, RX 570 (radeonsi) + onboard AMD graphics (radeon). It seems to be fixed in 5.11.7 as in this bug: https://bugzilla.kernel.org/show_bug.cgi?id=212137

So I guess the new 5.11 kernel is somewhat unstable right now W.R.T. the radeon driver.
