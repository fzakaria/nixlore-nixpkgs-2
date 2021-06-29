From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: Install udev-rules file
Date: Tue, 29 Jun 2021 10:55:46 +0000
Message-ID: <128205.c870492114@nixpkgs.nixlore.dev>
In-Reply-To: <128205@nixpkgs.nixlore.dev>
References: <128205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128205#issuecomment-870492114
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if it really makes sense to use a seperate group for programmer devices

Isn't this what `plugdev` is for? I'm trying to think of the benefits of having separate groups. From my perspective it sounds like a hassle without a tangible increase to security... What do other distros do?
