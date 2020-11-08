From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme service fails at step NAMESPACE spawning
Date: Sun, 08 Nov 2020 11:24:15 +0000
Message-ID: <103121.c723563711@nixpkgs.nixlore.dev>
In-Reply-To: <103121@nixpkgs.nixlore.dev>
References: <103121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103121#issuecomment-723563711
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you still have state from the old module in /var/lib/acme you could try to move it somwhere else, re-run the system activation script and see if that unbreaks the services.
