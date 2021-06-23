From: "juanibiapina" <juanibiapina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disabling gdm.autoSuspend still auto suspends
Date: Wed, 23 Jun 2021 10:33:51 +0000
Message-ID: <100390.c866724915@nixpkgs.nixlore.dev>
In-Reply-To: <100390@nixpkgs.nixlore.dev>
References: <100390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100390#issuecomment-866724915
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dconf dump /org/gnome/settings-daemon/plugins/power/` returns nothing for me on unstable. I have `autoSuspend` set to false and it still suspends. (I not 100% sure this is caused by gdm).
