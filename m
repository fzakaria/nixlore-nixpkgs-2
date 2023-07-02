From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud25Packages.apps.recognize: init at 3.3.6
Date: Sun, 02 Jul 2023 19:47:07 +0000
Message-ID: <211631.c1616797781@nixpkgs.nixlore.dev>
In-Reply-To: <211631@nixpkgs.nixlore.dev>
References: <211631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211631#issuecomment-1616797781
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for your insight! If I might ask why add the packages to the user not the path of the phpfpm service? And I think you meant to write preStart or postStart not script for your workaround did you?
EDIT: Also did you do something different on nixos-23.05 where nodejs 14 is not in the cache and marked as insecure?
