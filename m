From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Thu, 18 May 2023 20:33:08 +0000
Message-ID: <232679.c1553611325@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1553611325
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weird, seems like raito has no declarative stuff configured so there should be no syncthing-init service anyway, since we only configure it if settings are set. but maybe that fails due to some default values making the set not-empty. I will take a look tomorrow to fix this to work as expected. Yeah the problem is always, that people only report their errors if after we merge them because no one chims into open PRs to check if it breaks their workflow :)

But yeah, sorry for the breakage. but I'm certain we will fix those minor issues in time.
