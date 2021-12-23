From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Thu, 23 Dec 2021 06:44:52 +0000
Message-ID: <95831.c1000082414@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-1000082414
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rstudio-server just calls their systemd service, so more of less the
same thing.  The file browser just shows a lot of entries for `/`, none
of which work properly.  There could be some config I've missed, I'm not
an rstudio expert. Feel free to replace with what @bcdarwin has done, I
just had some time this morning to push this along.
