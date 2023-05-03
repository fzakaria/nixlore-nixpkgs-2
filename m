From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber: Failed to open media device at /dev/media0: No such file or directory
Date: Wed, 03 May 2023 21:27:35 +0000
Message-ID: <229727.c1533774209@nixpkgs.nixlore.dev>
In-Reply-To: <229727@nixpkgs.nixlore.dev>
References: <229727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229727#issuecomment-1533774209
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I found what causes the flakiness in the gnome login fails. That seems unrelated.
It fails only when I log in too quickly. When I wait a little before logging in it works fine.

After testing with and without a camera I get 2-5 USB device resets.
