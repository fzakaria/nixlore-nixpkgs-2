From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 109: wordpress-5.7.4: 1 advisory [9.8]
Date: Tue, 14 Dec 2021 19:18:08 +0000
Message-ID: <150710.c993899765@nixpkgs.nixlore.dev>
In-Reply-To: <150710@nixpkgs.nixlore.dev>
References: <150710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150710#issuecomment-993899765
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great. I personally would like to declare this a wontfix because it only affects people that use plugins that are not from the Wordpress.org Plugin directory as far as I understand. If we still want to fix this (which would be relevant for people who have third-party plugins) we would probably need to update stable to 5.8 which I think was never done before.
