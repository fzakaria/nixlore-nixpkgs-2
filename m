From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Fri, 03 Jul 2020 11:05:42 +0000
Message-ID: <91504.c653491686@nixpkgs.nixlore.dev>
In-Reply-To: <91504@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#issuecomment-653491686
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be more precise, you can run something like `nix-shell -A evolution-ews --run "pkg-config camel-1.2 --variable camel_providerdir"`, which will spit out something like `/nix/store/7yds4g5hb0ig7zqg4nkc03ng07vhbn6a-evolution-data-server-3.36.3/lib/evolution-data-server/camel-providers` so you will put `PKG_CONFIG_CAMEL_1_2_CAMEL_PROVIDERDIR = "${placeholder "out"}/lib/evolution-data-server/camel-providers";` to the expression.
