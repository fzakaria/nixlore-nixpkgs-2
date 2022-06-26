From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xdg.portal: deprecate gtkUsePortal option
Date: Sun, 26 Jun 2022 19:20:22 +0000
Message-ID: <179204.c1166621702@nixpkgs.nixlore.dev>
In-Reply-To: <179204@nixpkgs.nixlore.dev>
References: <179204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179204#issuecomment-1166621702
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this! I'm wondering if it might be better to remove the option entirely, though? Maybe like "The option ... has been removed due to it causing unexpected problems. If you are sure you still want this behavior, you can set `environment.sessionVariables.GTK_USE_PORTAL`."
