From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/{sway,cagebreak}: Disable on aarch64-linux
Date: Thu, 27 May 2021 15:38:59 +0000
Message-ID: <124583.c849736708@nixpkgs.nixlore.dev>
In-Reply-To: <124583@nixpkgs.nixlore.dev>
References: <124583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124583#issuecomment-849736708
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't even bother to check if we still run tests on `i686-linux` tbh. It's kinda cool that the test started succeeding there but I don't think it really adds any value (I'm not keen on fixing bugs on that platform, there's likely no one watching the tests, and if the need arises we could quickly re-enable the tests on that platform). It also seems like `qboot` is the only test that explicitly includes `i686-linux`. So it's probably best to disable the test on that platform as well (at least until someone becomes a dedicated maintainer for that platform).
