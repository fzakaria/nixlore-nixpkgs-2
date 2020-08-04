From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications segfaults
Date: Tue, 04 Aug 2020 20:50:04 +0000
Message-ID: <94645.c668818169@nixpkgs.nixlore.dev>
In-Reply-To: <94645@nixpkgs.nixlore.dev>
References: <94645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94645#issuecomment-668818169
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running `nix run -f. tdesktop -c telegram-desktop` on current latest channels and I don't experience such crash. Do you have `$QT_PLUGIN_PATH` set to something? BTW, maybe it's not related but I see you are on Kernel 5.4.54 which is a bit old - currently we are at 5.7.11.
