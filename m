From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rmarkdown: add pandoc as buildInput
Date: Mon, 03 Oct 2022 22:10:07 +0000
Message-ID: <193669.c1266119895@nixpkgs.nixlore.dev>
In-Reply-To: <193669@nixpkgs.nixlore.dev>
References: <193669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193669#issuecomment-1266119895
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The standard override should work, hard to see what's wrong above. Maybe you need `final.pandoc` instead of `pkgs.pandoc`?
