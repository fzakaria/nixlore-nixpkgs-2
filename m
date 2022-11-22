From: "ck3mp3r" <ck3mp3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools buildImage and streamLayeredImage ignores architecture in config
Date: Tue, 22 Nov 2022 09:54:11 +0000
Message-ID: <200725.c1323394333@nixpkgs.nixlore.dev>
In-Reply-To: <200725@nixpkgs.nixlore.dev>
References: <200725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200725#issuecomment-1323394333
X-GitHub-Login: ck3mp3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the architecture setting doesn't seem to end up in the config section of the actual manifest, I have decided to add it to the buildImage and streamLayeredImage functions themselves. There is a PR waiting to be merged to fix this issue. #201902
