From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scanning with utsushi results in SIGPIPE after upgrade to 22.05
Date: Mon, 08 Aug 2022 17:23:02 +0000
Message-ID: <177572.c1208398804@nixpkgs.nixlore.dev>
In-Reply-To: <177572@nixpkgs.nixlore.dev>
References: <177572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177572#issuecomment-1208398804
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, @abbradar, I started looking into this again and noticed that in 526238b288baafd99bb4fb6a69ead3f9db0c7f0a you switched the sources from the `utsushi` to the `imagescan` repository on gitlab.

I'm wondering what the reason for this was. Do you remember?
