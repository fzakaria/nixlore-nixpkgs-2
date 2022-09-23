From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Fri, 23 Sep 2022 07:29:18 +0000
Message-ID: <188273.c1255881646@nixpkgs.nixlore.dev>
In-Reply-To: <188273@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#issuecomment-1255881646
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, klipper flasher misses some dependencies, namely `dfu-util` and `python3`, and that's something that could be fixed better.

(even after adding dfu-util it didn't seem to work — I remember it being not as obvious last time I've tried it and succeeded)
