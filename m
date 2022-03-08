From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative user profile pictures
Date: Tue, 08 Mar 2022 10:21:51 +0000
Message-ID: <163080.c1061622465@nixpkgs.nixlore.dev>
In-Reply-To: <163080@nixpkgs.nixlore.dev>
References: <163080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163080#issuecomment-1061622465
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would also be great to work with Pantheon since we don't have the users settings. (cc @NixOS/pantheon)

We could use something like `users.users.<name>.avatar`. Is there a standard how this is called?

We can specify an image there that we have in our configuration directory and every DE can use it, which might need DE specific code.

Related issues:

- https://github.com/NixOS/nixpkgs/issues/73976
- LightDM: https://wiki.archlinux.org/title/LightDM#Changing_your_avatar
- GDM: https://superuser.com/a/1640007
