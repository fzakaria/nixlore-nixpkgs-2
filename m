From: "claudiiii" <claudiiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: login not saved
Date: Wed, 10 Mar 2021 17:48:27 +0000
Message-ID: <115383.c795812213@nixpkgs.nixlore.dev>
In-Reply-To: <115383@nixpkgs.nixlore.dev>
References: <115383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115383#issuecomment-795812213
X-GitHub-Login: claudiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It crashes after a few seconds if I don't add the `qtWrapperArgs`. But I also had to move the cache to prevent if from segfaulting as described in #114468.
