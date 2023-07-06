From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDictsChromium: init at 115.0.5790.170
Date: Thu, 06 Jul 2023 20:08:46 +0000
Message-ID: <238805.r1517234037@nixpkgs.nixlore.dev>
In-Reply-To: <238805@nixpkgs.nixlore.dev>
References: <238805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238805#pullrequestreview-1517234037
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes looks good

> these files could be linked into ~/.config/chromium/Dictionaries to make spell checking work in ungoogled-chromium, my plan would be to adopt this into the chromium home-manager module.

Would it work to add the config to `/etc/xdg`?
