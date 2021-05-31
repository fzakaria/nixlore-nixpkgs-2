From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Mon, 31 May 2021 09:13:17 +0000
Message-ID: <124210.c851347574@nixpkgs.nixlore.dev>
In-Reply-To: <124210@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#issuecomment-851347574
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed an experimental libSystem compatibility patch, let's see if this works. :eyes:

I don't have a working Darwin machine handy right now, but as I remember it, libSystem makes both libm and libcrypt redundant, but only provides a compatibility symlink for the former.
