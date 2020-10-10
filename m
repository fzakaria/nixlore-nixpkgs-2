From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AnyDesk: Accept connection window is empty
Date: Sat, 10 Oct 2020 13:14:16 +0000
Message-ID: <91782.c706547577@nixpkgs.nixlore.dev>
In-Reply-To: <91782@nixpkgs.nixlore.dev>
References: <91782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91782#issuecomment-706547577
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm the issue in 20.03.
It didn't exist in 19.03. 
It appears only after some use, the window then takes this state. Removing ~/.anydesk doesn't fix it. Rebooting or cold start doesn't fix it.

I can't start anydesk via `anydesk --service`, it just returns without executing anything.

Pinging for awareness to top latest package contributors: @r-ryantm  @jonringer
