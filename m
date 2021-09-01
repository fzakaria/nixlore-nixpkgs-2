From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on initial startup
Date: Wed, 01 Sep 2021 07:51:19 +0000
Message-ID: <121594.c910031713@nixpkgs.nixlore.dev>
In-Reply-To: <121594@nixpkgs.nixlore.dev>
References: <121594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121594#issuecomment-910031713
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I faced such a crash now with 3.3.2 and I only had to delete `~/.cache/Nextcloud` and `~/.local/share/Nextcloud` - No need to delete `~/.config/Nextcloud`. Thanks all for the investigation!

Let's not close this issue for a while so it will be visible for others in the near future.
