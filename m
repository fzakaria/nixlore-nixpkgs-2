From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: location.provider = "geoclue2" / services.geoclue2 is hitting daily limit exceeted
Date: Tue, 19 Jan 2021 23:57:06 +0000
Message-ID: <110031.c763220640@nixpkgs.nixlore.dev>
In-Reply-To: <110031@nixpkgs.nixlore.dev>
References: <110031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110031#issuecomment-763220640
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this! I was wondering why occasionally redshift would get stuck waiting for the location. It looks like Mozilla is recommending that distros register their own key now that they're finding heavy load on the geoclue key: https://gitlab.freedesktop.org/geoclue/geoclue/-/issues/136#note_670454.
