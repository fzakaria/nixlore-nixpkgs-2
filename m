From: "jamesbt365" <jamesbt365@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [osu-lazer] The game cannot detect the tablet.
Date: Sun, 05 Nov 2023 12:25:09 +0000
Message-ID: <146636.c1793722595@nixpkgs.nixlore.dev>
In-Reply-To: <146636@nixpkgs.nixlore.dev>
References: <146636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146636#issuecomment-1793722595
X-GitHub-Login: jamesbt365
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason this happens is because this package does not include udev rules for OTD, thats why when you install OTD it works because it comes with the required udev rules.
