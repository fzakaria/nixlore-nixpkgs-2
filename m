From: "luhuaei" <luhuaei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: termpdfpy is broken
Date: Mon, 09 Aug 2021 02:00:30 +0000
Message-ID: <126384.c894906762@nixpkgs.nixlore.dev>
In-Reply-To: <126384@nixpkgs.nixlore.dev>
References: <126384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126384#issuecomment-894906762
X-GitHub-Login: luhuaei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the root reason is `setup.py` don't include nix support, so that swig don't add relativate libraries.
