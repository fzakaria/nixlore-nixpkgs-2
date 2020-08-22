From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.imwheel: sleep 3s before restarting
Date: Sat, 22 Aug 2020 12:59:48 +0000
Message-ID: <95986.c678638198@nixpkgs.nixlore.dev>
In-Reply-To: <95986@nixpkgs.nixlore.dev>
References: <95986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95986#issuecomment-678638198
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no error. Even `systemctl --user status` shows everything is fine but imwheel does nothing. For instance if you would use imwheel to set high speed of scrolling wheel, after the boot / start of session this would not take any effect. Service is running but has no effect at all. After restarting the service, imwheel would start working. I don't really know how imwheel works but it seems it's racing with something and if it starts too early it simply doesn't work.
