From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud25Packages.apps.recognize: init at 3.3.6
Date: Mon, 03 Jul 2023 13:39:59 +0000
Message-ID: <211631.c1618287489@nixpkgs.nixlore.dev>
In-Reply-To: <211631@nixpkgs.nixlore.dev>
References: <211631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211631#issuecomment-1618287489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I might ask why add the packages to the user not the path of the phpfpm service?

Updates sometimes break and having the package available makes it easier to fix up by hand. 

> Also did you do something different on nixos-23.05 where nodejs 14 is not in the cache and marked as insecure?

The app only support nodejs 14, so no.
