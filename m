From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: todoist-electron : App doesnt open browser while login
Date: Mon, 19 Jun 2023 20:40:51 +0000
Message-ID: <166202.c1597734493@nixpkgs.nixlore.dev>
In-Reply-To: <166202@nixpkgs.nixlore.dev>
References: <166202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166202#issuecomment-1597734493
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `xdg-utils` installed? Todoist uses `xdg-open` from your PATH to open a browser for login.
