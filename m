From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS fails to build with latest kernel
Date: Mon, 17 Aug 2020 17:01:46 +0000
Message-ID: <91509.c674997648@nixpkgs.nixlore.dev>
In-Reply-To: <91509@nixpkgs.nixlore.dev>
References: <91509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91509#issuecomment-674997648
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the additional details! I guess it depends on how solid ZFS is for kernels that are not officially supported, and from the sound of it things are pretty stable.

I’m not sure having `latest` refer to different kernels based on the rest of the configuration is the way to go. If you just want the latest kernel that works with your setup that seems like a good solution, but if you need the latest kernel for e.g. hardware support, it could be difficult to figure out which of your settings is blocking the upgrade.
