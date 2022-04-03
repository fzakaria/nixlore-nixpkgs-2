From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unicode-emoji: 12.1 -> 14.0; cldr-common: init at 40.0; ibus: update for Emoji 14
Date: Sun, 03 Apr 2022 17:34:40 +0000
Message-ID: <166160.c1086914444@nixpkgs.nixlore.dev>
In-Reply-To: <166160@nixpkgs.nixlore.dev>
References: <166160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166160#issuecomment-1086914444
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked into using this for fcitx5, and unlike ibus, fcitx5 uses the annotation files directly. Since both ibus and fcitx only use annotation data from CLDR, I can probably avoid adding >200 MB to the closure by only using the annotation files from the CLDR zip, so I'm gonna look into doing that instead.
