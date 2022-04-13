From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.niwidgets: init at 0.2.2
Date: Wed, 13 Apr 2022 14:20:08 +0000
Message-ID: <168423.c1098110509@nixpkgs.nixlore.dev>
In-Reply-To: <168423@nixpkgs.nixlore.dev>
References: <168423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168423#issuecomment-1098110509
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also looking at the OfBorg failures for darwin and linux, it looks like the the test directory is read only during check phase where the test suite is attempting to create files. Any suggestions for how to work around this (it doesn't seem to be the case when I build locally, don't know if this is CI or NixOS or something weird about my set up)
