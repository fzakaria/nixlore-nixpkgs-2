From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-zstandard fails to install
Date: Thu, 02 Jul 2020 19:52:15 +0000
Message-ID: <92075.c653193081@nixpkgs.nixlore.dev>
In-Reply-To: <92075@nixpkgs.nixlore.dev>
References: <92075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92075#issuecomment-653193081
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed dependency in 0091e0358bec6952511786b28676753b02bdf860.

I typically don't bother with random "leaf" packages. The reason I looked deeper at this issue is because of the collision which is something we really should avoid. So, feel free to open a PR with an update.
