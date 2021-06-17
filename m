From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plank: gsettings schema not installed
Date: Thu, 17 Jun 2021 20:22:07 +0000
Message-ID: <126212.c863539148@nixpkgs.nixlore.dev>
In-Reply-To: <126212@nixpkgs.nixlore.dev>
References: <126212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126212#issuecomment-863539148
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a workaround
```
environment.variables.XDG_DATA_DIRS = [ "${pkgs.plank}/share/gsettings-schemas/${pkgs.plank.name}" ];
```
