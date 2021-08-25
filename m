From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.05] (KDE Plasma) Network connections page just doesn't open
Date: Wed, 25 Aug 2021 19:42:20 +0000
Message-ID: <125545.c905821219@nixpkgs.nixlore.dev>
In-Reply-To: <125545@nixpkgs.nixlore.dev>
References: <125545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125545#issuecomment-905821219
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also experiencing this issue. Do you think the issue has something to do with some stored state (either system or user)?

I did realize that there wasnt proper migration code for some settings (example: shortcuts which contains some duplicates which are thankfully reported when attempted to be used). Maybe that is the issue. I will try create a new user to test out this theory when I get a chance too. Also, do you know in which file this state (network/wifi settings) is stored?
