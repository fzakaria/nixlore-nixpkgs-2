From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to increate ulimit nofile when using systemd
Date: Thu, 15 May 2025 17:35:40 +0000
Message-ID: <159964.c2884584550@nixpkgs.nixlore.dev>
In-Reply-To: <159964@nixpkgs.nixlore.dev>
References: <159964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159964#issuecomment-2884584550
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the confusion here may be stemming from the fact that shells impose soft limits; some folks' problem may not be the OS. Try just running `ulimit --file-descriptor-count 32768` and see whether that fixes issues for you within a particular shell session.
