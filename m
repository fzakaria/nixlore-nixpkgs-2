From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mirage-im: not working
Date: Sat, 21 Jan 2023 14:46:07 +0000
Message-ID: <211066.c1399264710@nixpkgs.nixlore.dev>
In-Reply-To: <211066@nixpkgs.nixlore.dev>
References: <211066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211066#issuecomment-1399264710
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The qml issue resulted in a segfault iirc. This just looks like dependencies were updated, and since mirage has been unmaintained upstream for more than a year, it broke. Maybe mirage should be removed from nixpkgs.
