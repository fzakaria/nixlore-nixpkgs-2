From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/update-users-groups: read access to /etc/shadow for group shadow
Date: Thu, 18 Mar 2021 19:59:02 +0000
Message-ID: <116644.c802247607@nixpkgs.nixlore.dev>
In-Reply-To: <116644@nixpkgs.nixlore.dev>
References: <116644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116644#issuecomment-802247607
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And you restarted the nginx unit afterwards? I've seen services need to be manually restarted despite the service definition changing underneath it.

Also try plain old `serviceConfig.Group = "shadow";`.

If still no dice, I have no idea :(
