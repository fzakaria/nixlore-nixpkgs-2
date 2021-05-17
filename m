From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on initial startup
Date: Mon, 17 May 2021 13:49:35 +0000
Message-ID: <121594.c842340440@nixpkgs.nixlore.dev>
In-Reply-To: <121594@nixpkgs.nixlore.dev>
References: <121594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121594#issuecomment-842340440
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm it's the issue at https://github.com/nextcloud/desktop/issues/3252 which has just been fixed upstream - the fix is not in 3.2.1 but should be in the next release after that.
