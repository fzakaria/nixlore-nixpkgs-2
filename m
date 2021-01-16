From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway with "exec" command would lost some env variables like GTK_IM_MODULE
Date: Sat, 16 Jan 2021 17:37:35 +0000
Message-ID: <109542.c761603247@nixpkgs.nixlore.dev>
In-Reply-To: <109542@nixpkgs.nixlore.dev>
References: <109542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109542#issuecomment-761603247
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, in that case it's a NixOS issue/limitation. I'll close this issue in favor of #109546 then as, at least in theory, this should affect all Wayland compositors (and their NixOS modules) and it would be ideal if we can write an abstraction for all of them. And thanks for your report.
