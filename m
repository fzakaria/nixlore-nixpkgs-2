From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eventual near-hangs with transparent hugepages
Date: Mon, 23 Jan 2023 16:44:31 +0000
Message-ID: <211548.c1400654504@nixpkgs.nixlore.dev>
In-Reply-To: <211548@nixpkgs.nixlore.dev>
References: <211548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211548#issuecomment-1400654504
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, MGLRU was enabled shortly after the update to 6.1, and it is fully enabled (0x0007) on my system. Disabling MGLRU when I'm already able to reproduce the bug does not help. I will check whether I can reproduce when disabling MGLRU just after boot.
