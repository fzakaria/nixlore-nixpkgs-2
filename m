From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us fails to start
Date: Sat, 08 Aug 2020 21:01:38 +0000
Message-ID: <94958.c670973438@nixpkgs.nixlore.dev>
In-Reply-To: <94958@nixpkgs.nixlore.dev>
References: <94958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94958#issuecomment-670973438
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try update your system and reboot it along with your user channels. Also, there should be logs somewhere at ~/.local/share or ~/.cache . I once experienced such issue and it was due to the system fonts not activated after system update.
