From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't detect UID/GID collisions
Date: Wed, 10 Feb 2021 17:14:56 +0000
Message-ID: <112647.c776871509@nixpkgs.nixlore.dev>
In-Reply-To: <112647@nixpkgs.nixlore.dev>
References: <112647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-776871509
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue looks like the user for nextcloud is not labeled as system user (which would cause it to be assigned an id below 1000).
I wonder if we should make explicitely specifying wether a user is system or normal mandatory (by not providing a default value to the option).
