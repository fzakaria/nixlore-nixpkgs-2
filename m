From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wordpress: DB_PASSWORD not always set
Date: Sun, 15 Jan 2023 16:09:13 +0000
Message-ID: <210893.c1383189278@nixpkgs.nixlore.dev>
In-Reply-To: <210893@nixpkgs.nixlore.dev>
References: <210893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210893#issuecomment-1383189278
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in a VM and you're right, setting DB_PASSWORD to '' seems to be the default case

![image](https://user-images.githubusercontent.com/757752/212552309-4e122027-a64a-4cb5-bb77-a537d2e2a48e.png)

We should fix that and add a comment in the Wordpress module that this is the default behavior.
Thanks for pointing that issue out!
