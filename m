From: "majestrate" <majestrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Sun, 29 May 2022 19:41:15 +0000
Message-ID: <175335.c1140512094@nixpkgs.nixlore.dev>
In-Reply-To: <175335@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#issuecomment-1140512094
X-GitHub-Login: majestrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

something that may make your life easier, we recently (sometime before the 0.9.8 tag) added loading config overrides via /var/lib/lokinet/conf.d directory. drop in files with an .ini suffix and they are loaded in lexicographical order.
