From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugfix: python-babel tests fail when not UTC around Eastern Daylight time
Date: Sun, 19 Mar 2023 17:40:38 +0000
Message-ID: <222013.r1347540133@nixpkgs.nixlore.dev>
In-Reply-To: <222013@nixpkgs.nixlore.dev>
References: <222013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222013#pullrequestreview-1347540133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we also want to add it at runtime if zoneinfo not always works?

https://github.com/python-babel/babel/blob/master/setup.py#L64-L68
