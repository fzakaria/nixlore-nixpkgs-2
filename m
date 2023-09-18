From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outputcheck: init at 0.4.2
Date: Mon, 18 Sep 2023 02:55:13 +0000
Message-ID: <255738.r1630219876@nixpkgs.nixlore.dev>
In-Reply-To: <255738@nixpkgs.nixlore.dev>
References: <255738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255738#pullrequestreview-1630219876
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this intended to be imported as a library as well?
If not, adding it to the top level instead of python-module is a good idea.
You can add this file in pkgs/by-name/.
