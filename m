From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: Fix launching flatpaks with `DBusActivatable=true`
Date: Thu, 23 Mar 2023 18:34:03 +0000
Message-ID: <222678.c1481707073@nixpkgs.nixlore.dev>
In-Reply-To: <222678@nixpkgs.nixlore.dev>
References: <222678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222678#issuecomment-1481707073
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no issue with https://github.com/NixOS/nixpkgs/pull/221408, only thing to note is that it is not a solution to https://github.com/NixOS/nixpkgs/issues/138956. I changed the patch to only change `.service` files that way it doesn't overlap with https://github.com/NixOS/nixpkgs/pull/221408 (although it would probably be best to combine the patch once one is merged).
