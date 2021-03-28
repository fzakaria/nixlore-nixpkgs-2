From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mattermost service fails to build in pure evaluation mode (e.g. with flakes)
Date: Sun, 28 Mar 2021 12:08:25 +0000
Message-ID: <111076.c808887993@nixpkgs.nixlore.dev>
In-Reply-To: <111076@nixpkgs.nixlore.dev>
References: <111076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111076#issuecomment-808887993
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could also create a config by using `pkgs.runCommandNoCC` - copy the config, apply transformations using shell language, output it to $out and use it as a path.
