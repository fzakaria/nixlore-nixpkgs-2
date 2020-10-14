From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add basic phpmyadmin implementation
Date: Wed, 14 Oct 2020 15:48:02 +0000
Message-ID: <100445.c708491679@nixpkgs.nixlore.dev>
In-Reply-To: <100445@nixpkgs.nixlore.dev>
References: <100445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100445#issuecomment-708491679
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse
> I'm always shocked to see new modules using `httpd` instead of `nginx` - what was your rationale here?

wordpress module is written for httpd and I'm still using httpd. I didn't want to run two webservers. An abstraction layer seems to be really needed but I won't be able to write one. I won't rewrite this but I'm fine if this is not merged.

> `phpmyadmin` security can be questionable and updates are **essential** to get out on time; what is your plan and commitment level to this package?

I'm watching the phpmyadmin repo and should be able to provide timely updates.

> configuring `phpmyadmin` should usually be pretty customized so can your module adequately satisfy these needs while adding an advantage over the sysadmin installing/configuring `phpmyadmin` on their own without a module?

I added code to configure phpmyadmin. This has the advantage of NixOS, namely being declarative.
