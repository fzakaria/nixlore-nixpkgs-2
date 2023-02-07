From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add plenary-nvim as a lua dependency
Date: Tue, 07 Feb 2023 22:28:02 +0000
Message-ID: <215183.c1421557107@nixpkgs.nixlore.dev>
In-Reply-To: <215183@nixpkgs.nixlore.dev>
References: <215183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215183#issuecomment-1421557107
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`doCheck = false;`

instead of manually adding this plugin, you should use the update script and add an override: https://nixos.org/manual/nixpkgs/unstable/#adding-new-plugins-to-nixpkgs

The tests seem to need typescript-language-server and might also need local network access because of that, which can run into other issues.
