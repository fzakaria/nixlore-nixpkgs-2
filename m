From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Enable networking by default
Date: Wed, 18 Nov 2020 08:00:04 +0000
Message-ID: <103146.c729506041@nixpkgs.nixlore.dev>
In-Reply-To: <103146@nixpkgs.nixlore.dev>
References: <103146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103146#issuecomment-729506041
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I responded to your comments and more than a week went by without any further objections. Providing the expected, vanilla feature set shouldn't be this controversial. Like I've stated twice already, the favicon fetching is still optional even when it's compiled in.

If you _really_ hate this, you can still use an override an disable it. If you want it in the build cache, you could even add a `keepassxcNoNetworking` attribute. Also, this is only in `master`, it hasn't been (and probably shouldn't be) backported to any stable release.
