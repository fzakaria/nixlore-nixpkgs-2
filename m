From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS containers ignore macAddress settings for virtual interfaces if systemd is not used
Date: Tue, 01 Nov 2022 21:59:35 +0000
Message-ID: <198636.c1299280044@nixpkgs.nixlore.dev>
In-Reply-To: <198636@nixpkgs.nixlore.dev>
References: <198636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198636#issuecomment-1299280044
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's more convenient to manage them from the other place. E.g. I don't want to copypaste the prefix in my nix configs.

It doesn't change the fact that current behaviour is unexpected/incorrect. A simple assertion would be lot better than a silent failure.
