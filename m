From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless: hardcoding ADMIN_{USER,PASSWORD} doesn't seem to work
Date: Thu, 17 Aug 2023 16:23:29 +0000
Message-ID: <249767.c1682593378@nixpkgs.nixlore.dev>
In-Reply-To: <249767@nixpkgs.nixlore.dev>
References: <249767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249767#issuecomment-1682593378
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And note, I've `sudo rm -rf /var/lib/paperless` several times to make sure there's not already a super user. And it looks like it's using sqlite with the db inside that dir, so blowing it away should be a valid "reset".
