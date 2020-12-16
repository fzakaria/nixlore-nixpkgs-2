From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system instability after updating systems
Date: Wed, 16 Dec 2020 12:21:56 +0000
Message-ID: <106791.c746208176@nixpkgs.nixlore.dev>
In-Reply-To: <106791@nixpkgs.nixlore.dev>
References: <106791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106791#issuecomment-746208176
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's simple: don't update to latest master. systemd 247 never reached the nixos-unstable channel so if you are using that channel you should not see these issues in the first place.
