From: "generic-pers0n" <generic-pers0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: Tenacity
Date: Fri, 07 Apr 2023 18:48:46 +0000
Message-ID: <225176.c1500544321@nixpkgs.nixlore.dev>
In-Reply-To: <225176@nixpkgs.nixlore.dev>
References: <225176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225176#issuecomment-1500544321
X-GitHub-Login: generic-pers0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I'm the new maintainer of Tenacity now, and I'm willing to help you guys in packaging Tenacity for NixOS. I'd like to mention a couple of changes in dependencies that Tenacity 1.3 beta 2 has compared to the current version packaged:

1. **Tenacity now builds against wxWidgets >= 3.1.6, including the latest version**. Therefore, the current patches used to get Tenacity to build against newer versions of wxWidgets can be dropped from this package.
2. **Tenacity supports FFmpeg 5.x**. Although I don't know how relevant this is since FFmpeg is optional, I'm listing this here anyway to assure anyone that we support modern versions of FFmpeg. Also, as of the latest git version of Tenacity 1.3, we cherry-picked upstream commits to add support for FFmpeg 6.0, so we should support that by our latest stable version as well.

Finally, if there is any issue with building the latest version of Tenacity, feel free to let us know over at https://codeberg.org/tenacityteam/tenacity/issues. We will be glad to assist you guys in figuring out what's going on and fix these issues before 1.3 stable is out. Additionally, if there need to be any additional patches, we will gladly accept those upstream in order to minimize the effort of maintaining Tenacity packages and to keep Tenacity consistent across multiple OSes and platforms. Just be sure to open a pull request at https://codeberg.org/tenacityteam/tenacity/pulls :D
