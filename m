From: "svavs" <svavs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Translation missing from certain Cinnamon components
Date: Sun, 16 May 2021 22:42:41 +0000
Message-ID: <121307.c841887985@nixpkgs.nixlore.dev>
In-Reply-To: <121307@nixpkgs.nixlore.dev>
References: <121307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121307#issuecomment-841887985
X-GitHub-Login: svavs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Cinnamon interface follows the system locale (i18n.defaultLocale), not exclusively english, if you install the cinnamon.cinnamon-translations package. This worked to me to have the system settings voices in italian.
The mintlocale is helpful to switch between system languages as far as I know.
