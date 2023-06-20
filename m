From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Tue, 20 Jun 2023 00:43:40 +0000
Message-ID: <232505.c1597915364@nixpkgs.nixlore.dev>
In-Reply-To: <232505@nixpkgs.nixlore.dev>
References: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505#issuecomment-1597915364
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is functionality being discussed upstream in systemd that would be very relevant to this usecase: https://github.com/systemd/systemd/issues/28075

I'm especially hesitant to increase the amount of internal complexity given that, since it may become obsolete and need ripping out again sooner than later.
