From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to NixOS 20.09, some applications do not start when using linuxPackages_hardened, complaining about chrome-sandbox
Date: Fri, 11 Sep 2020 07:55:36 +0000
Message-ID: <97682.c690938824@nixpkgs.nixlore.dev>
In-Reply-To: <97682@nixpkgs.nixlore.dev>
References: <97682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97682#issuecomment-690938824
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely a duplicate of #89599 (basically `chromiumSuidSandbox` is deprecated but the normal unprivileged-user-namespace sandbox doesn't work with the Linux hardened profile by default).
