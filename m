From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Thu, 23 Dec 2021 06:34:14 +0000
Message-ID: <95831.c1000078752@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-1000078752
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jbedo! I know @bcdarwin was working on this as well, curious to see if he has any suggestions. I see the module is calling rserver directly, I think that is probably preferable to using the included `rstudio-server` shell script. What's wrong with the file browser window?

And yes happy to be a maintainer for this, not sure how useful I will be, but I'll try to help address any issues.
