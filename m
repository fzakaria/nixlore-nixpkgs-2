From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero: 0.17.1.1 -> 0.17.1.3
Date: Mon, 09 Nov 2020 16:30:49 +0000
Message-ID: <103208.c724124052@nixpkgs.nixlore.dev>
In-Reply-To: <103208@nixpkgs.nixlore.dev>
References: <103208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103208#issuecomment-724124052
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `CMAKE_PREFIX_PATH` became so large that the command line of gcc is geing truncated.
