From: "rhogenson" <rhogenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris Battle.net Install fails due to `curl`.
Date: Fri, 03 Mar 2023 04:53:40 +0000
Message-ID: <214375.c1452970066@nixpkgs.nixlore.dev>
In-Reply-To: <214375@nixpkgs.nixlore.dev>
References: <214375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214375#issuecomment-1452970066
X-GitHub-Login: rhogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, if you delete the `~/.local/share/lutris`, it will fall back to using system winetricks.
