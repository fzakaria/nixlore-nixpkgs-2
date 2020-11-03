From: "paralin" <paralin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64: gtk+3 dependency cairo-xlib not found
Date: Tue, 03 Nov 2020 18:16:10 +0000
Message-ID: <102137.c721296032@nixpkgs.nixlore.dev>
In-Reply-To: <102137@nixpkgs.nixlore.dev>
References: <102137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102137#issuecomment-721296032
X-GitHub-Login: paralin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it's due to `  environment.noXlibs = mkDefault true;` in the docker-image configuration.
