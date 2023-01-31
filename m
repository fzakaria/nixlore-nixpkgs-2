From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cinnamon.cinnamon-common: various changes
Date: Tue, 31 Jan 2023 09:23:36 +0000
Message-ID: <213561.c1410024679@nixpkgs.nixlore.dev>
In-Reply-To: <213561@nixpkgs.nixlore.dev>
References: <213561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213561#issuecomment-1410024679
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reminds me that we are under [`libsoup3` migration](https://people.canonical.com/~ubuntu-archive/transitions/html/libsoup3.html) and this is the start of pulling `libsoup3` stuff in cinnamon package. Sooner or later when cinnamon takes action we need to switch `timezonemap` to its `libsoup3` port and get rid of `libsoup2`.
