From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Thu, 28 Dec 2023 19:45:35 +0000
Message-ID: <245155.c1871446535@nixpkgs.nixlore.dev>
In-Reply-To: <245155@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#issuecomment-1871446535
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw we may want to consider putting them into extraOptions as well.

I did some research and it seems possible with a little bit of patching in Nextcloud to drop most of the stuff for `maintenance:install` and make it read everything from the config instead which is what I'd like to explore further. With that, most of the options - including these - can be placed into extraOptions (which should be renamed to settings eventually).
