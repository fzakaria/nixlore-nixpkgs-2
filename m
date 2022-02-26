From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: xdg-mime call doesn't work under certain circumstances
Date: Sat, 26 Feb 2022 19:08:46 +0000
Message-ID: <161901.c1052473968@nixpkgs.nixlore.dev>
In-Reply-To: <161901@nixpkgs.nixlore.dev>
References: <161901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161901#issuecomment-1052473968
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further research, it seems as if we need to use `makeWrapper` to add `xdg-utils` to the `PATH` of the nextcloud-client binary.
