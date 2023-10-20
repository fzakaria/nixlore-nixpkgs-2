From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 22.11 does not support AMD Raphael 7000 series integrated graphics
Date: Fri, 20 Oct 2023 09:38:05 +0000
Message-ID: <209327.c1772405929@nixpkgs.nixlore.dev>
In-Reply-To: <209327@nixpkgs.nixlore.dev>
References: <209327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209327#issuecomment-1772405929
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am pretty sure this is due to 22.11 using the LTS kernel 5.15 which does not have support for AMD Raphael integrated graphics which was added in 5.18. I was able to workaround this by using a newer kernel version, but it took me several hours as a new user to figure out how to do this.

NixOS 23.05 uses Linux 6.1 by default. Closing.
