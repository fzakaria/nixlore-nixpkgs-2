From: "yavko" <yavko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: init at 0.13.0
Date: Tue, 04 Jul 2023 09:58:43 +0000
Message-ID: <241277.c1619936576@nixpkgs.nixlore.dev>
In-Reply-To: <241277@nixpkgs.nixlore.dev>
References: <241277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241277#issuecomment-1619936576
X-GitHub-Login: yavko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi as the author and essentially maintainer of the package, I just wanna say that there are some possibly unnecessary dependencies included with the GTK wrapper. Though I haven't been able to test for which ones aren't needed, for nixpkgs it should probably be cleaned up. Also I am willing to port the home manager module to NixOS if needed, as I also wrote it and know it quite well.
