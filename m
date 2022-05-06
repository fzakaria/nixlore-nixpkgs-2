From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Fri, 06 May 2022 12:14:33 +0000
Message-ID: <147486.c1119552518@nixpkgs.nixlore.dev>
In-Reply-To: <147486@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#issuecomment-1119552518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran the source files through `nixfmt` (without any parameters). Should I use something else to format the code?

nixfmt does enforce 80 line length with not ideal new lines. We don't really care about line length as long as it isn't to long. I would recommend to not format files if you are just changing a few lines to avoid it all together. I can personally recommend nixpkgs-fmt which generally works better for me and does not enforce line lengths.
