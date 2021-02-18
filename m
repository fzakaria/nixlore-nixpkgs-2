From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddy: import Error during parsing: File to import not found
Date: Thu, 18 Feb 2021 13:18:58 +0000
Message-ID: <113534.c781337752@nixpkgs.nixlore.dev>
In-Reply-To: <113534@nixpkgs.nixlore.dev>
References: <113534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113534#issuecomment-781337752
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse what exactly do you want to see?

For a workaround, i just copied everything into the NixOS option: https://codeberg.org/davidak/nixos-config/src/commit/72097b257c91d9f03a9d58d36a476d3c343be5d4/machines/atomic/configuration.nix#L223-L380

But in some cases, it's nice to have the webserver config. together with the website sourcecode: https://codeberg.org/davidak/webseite/src/commit/15dbc025bb6b175b7f26e10fbe088ae18970be10/files/Caddyfile
