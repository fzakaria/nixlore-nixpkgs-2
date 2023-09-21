From: "materusPL" <materusPL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: fix script plugin path
Date: Thu, 21 Sep 2023 19:40:09 +0000
Message-ID: <249337.c1730190603@nixpkgs.nixlore.dev>
In-Reply-To: <249337@nixpkgs.nixlore.dev>
References: <249337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249337#issuecomment-1730190603
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason this shouldn't be backported to 23.05 stable once it's merged?

On 23.05 obs-studio is in version  29.0.2. This version have a bit different cmake files than 29.1.3
So it would require backporting update to 29.1.3 or making other patch ( from quick look it seems just adding new line but still different patch)
