From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.octref.vetur: init at 0.34.1
Date: Mon, 07 Jun 2021 22:49:28 +0000
Message-ID: <126128.c856311887@nixpkgs.nixlore.dev>
In-Reply-To: <126128@nixpkgs.nixlore.dev>
References: <126128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126128#issuecomment-856311887
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for adding this!

There is one improvement that can be done if you are interested!
Currently this relies on a global install of vls. If you wanted to specify vls as a dependency to this plugin you could do something similar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vscode-extensions/default.nix#L113
Let me know if you want more details

In case you have no time to go further, let me know, I'm fine to merge as is.
