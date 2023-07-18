From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Tue, 18 Jul 2023 18:58:39 +0000
Message-ID: <232414.c1640800039@nixpkgs.nixlore.dev>
In-Reply-To: <232414@nixpkgs.nixlore.dev>
References: <232414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232414#issuecomment-1640800039
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I actually think this is not a good solution. As far as I recall there is no guarantee whatsoever that a package name on PyPI will match with a wheel name.
