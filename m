From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5 does not use extraLayouts
Date: Mon, 29 Nov 2021 11:40:20 +0000
Message-ID: <147652.c981555584@nixpkgs.nixlore.dev>
In-Reply-To: <147652@nixpkgs.nixlore.dev>
References: <147652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147652#issuecomment-981555584
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS 21.11, all `extraLayouts` does is exporting this environment variable: `XKB_CONFIG_ROOT`.
Can you check if it's defined and pointing to to a directory that contains your layout? Maybe KDE is changing it.
