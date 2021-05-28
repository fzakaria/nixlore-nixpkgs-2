From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.05 Feature Freeze
Date: Fri, 28 May 2021 19:03:12 +0000
Message-ID: <121972.c850609665@nixpkgs.nixlore.dev>
In-Reply-To: <121972@nixpkgs.nixlore.dev>
References: <121972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121972#issuecomment-850609665
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/124776

If this could be included in the 21.05 release then current users using the nixpkgs.config.dwm.patches interface wouldn't end up with a broken system on upgrade. For me the upgrade worked but I had default dwm, meaning no keybindings, application preferences etc. I propose not removing the interface, but in general when interfaces are removed like this it would be better to throw an error with a message on how to migrate.
