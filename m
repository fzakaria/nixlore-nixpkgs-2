From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dunst: regression from #142716
Date: Wed, 27 Oct 2021 08:43:21 +0000
Message-ID: <143043.c952680385@nixpkgs.nixlore.dev>
In-Reply-To: <143043@nixpkgs.nixlore.dev>
References: <143043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143043#issuecomment-952680385
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you run dunst (e.g. as systemd user service)?
I get `free(): double free detected in tcache 2` followed by a core dump when running dunst manually from the command line.. it works fine from a user service setup.
