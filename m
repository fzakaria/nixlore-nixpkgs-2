From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-users-groups: update hashedPassword in /etc/shadow
Date: Sat, 24 Dec 2022 18:20:15 +0000
Message-ID: <207593.c1364567677@nixpkgs.nixlore.dev>
In-Reply-To: <207593@nixpkgs.nixlore.dev>
References: <207593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207593#issuecomment-1364567677
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> okay thanks for input. do we know why `users.mutableUsers = true;` is the default? Is it just to allow user manipulation via useradd and groupadd ?

My understanding is that declarative users are nice but should be a conscious decision because of how they can break a lot of stuff and `nixos-rebuild switch` is not necessarily going to work under broken users / groups.
