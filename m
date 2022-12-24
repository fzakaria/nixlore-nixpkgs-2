From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-users-groups: update hashedPassword in /etc/shadow
Date: Sat, 24 Dec 2022 17:44:13 +0000
Message-ID: <207593.c1364562495@nixpkgs.nixlore.dev>
In-Reply-To: <207593@nixpkgs.nixlore.dev>
References: <207593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207593#issuecomment-1364562495
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm. yes this contradicts with the mutabe users statement `The initial password for a user will be set according to users.users, but existing passwords will not be changed.`
But wait a minute do you think I would achieve the same by using `users.mutableUsers = false;`?

Edit: it seems like my changes would not be needed as long as I use `users.mutableUsers = false;`
