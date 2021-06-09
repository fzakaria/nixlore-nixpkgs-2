From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: needs networkmanager to avoid crash for some users
Date: Wed, 09 Jun 2021 17:52:04 +0000
Message-ID: <126381.c857911492@nixpkgs.nixlore.dev>
In-Reply-To: <126381@nixpkgs.nixlore.dev>
References: <126381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126381#issuecomment-857911492
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, that crashes in the exact same way as I was experiencing before. I'll do some digging to see if it's actually loading libnm from the vendored libraries in a bit.
