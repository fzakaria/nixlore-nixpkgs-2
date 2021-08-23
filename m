From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox 6.1.22 fails to load libpulse.so
Date: Mon, 23 Aug 2021 13:03:56 +0000
Message-ID: <123851.c903746567@nixpkgs.nixlore.dev>
In-Reply-To: <123851@nixpkgs.nixlore.dev>
References: <123851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123851#issuecomment-903746567
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that per #133341, in newer versions of VirtualBox, the VM fails to launch completely, and you must disable audio in the machine settings in order for it to launch.
