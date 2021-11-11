From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Thu, 11 Nov 2021 22:29:24 +0000
Message-ID: <145382.c966671234@nixpkgs.nixlore.dev>
In-Reply-To: <145382@nixpkgs.nixlore.dev>
References: <145382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145382#issuecomment-966671234
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for doing these. Please have a look at the collision and add it to `extensionRenames.nix`. Note that we already have a manually packaged version of `unredirect@vaina.lt`, and that we are using a custom name due to backwards compatibility. (Also, feel free to ping me for review on anything extensions-related)
