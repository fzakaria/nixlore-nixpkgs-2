From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.co2signal: init at 0.4.2
Date: Thu, 20 Jan 2022 13:15:13 +0000
Message-ID: <155848.r858219421@nixpkgs.nixlore.dev>
In-Reply-To: <155848@nixpkgs.nixlore.dev>
References: <155848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155848#pullrequestreview-858219421
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a side notes:
This module still uses [`distutils`](https://github.com/danielsjf/CO2Signal/blob/master/setup.py#L1) which are marked as [deprecated](https://www.python.org/dev/peps/pep-0632/) and will be removed with Python 3.12.
