From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Fri, 18 Nov 2022 16:31:24 +0000
Message-ID: <201780.c1320254185@nixpkgs.nixlore.dev>
In-Reply-To: <201780@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#issuecomment-1320254185
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funny, i did try to build a package for notify_push some days ago for a personal nextcloud instance.
I guess the module integration directly to the nextcloud module would be a nice(r) user experience.

If you want you can peek into the stuff i did until now to set it up as a starting point here is the link: https://github.com/Shawn8901/nix-configuration/blob/main/modules/nixos/notify_push.nix
I did have to run `nextcloud-occ notify_push:setup` once (which should not be done imperative) and my module is missing declarative configuration to enable the app on nextcloud side and the redis setup could be done then (just as hint what  is missing). 
The redis part is currently done on the nextcloud config for me, which would be then in the module: https://github.com/Shawn8901/nix-configuration/blob/6633d5b18d80bb6456d47d99c4a099720fd5bccf/machines/next/configuration.nix#L89 
I did not yet do a PR for my things as its still hot code and the mentioned parts are missing, but feel free to use that as starting point if it helps.
