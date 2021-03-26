From: "epigramengineer" <epigramengineer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch with `You are missing the following 32-bit libraries, and Steam may not run: libc.so.6`
Date: Fri, 26 Mar 2021 19:36:45 +0000
Message-ID: <108163.c808466329@nixpkgs.nixlore.dev>
In-Reply-To: <108163@nixpkgs.nixlore.dev>
References: <108163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108163#issuecomment-808466329
X-GitHub-Login: epigramengineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used flatpak to get around this for a while, and got it working again by uninstalling steam, purging all steam files from ~/.steam and ~/.local/share/Steam and then reinstalling steam.
