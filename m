From: "h3ndrik" <h3ndrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pixelfed nixos module can't serve images
Date: Wed, 22 Jan 2025 19:01:11 +0000
Message-ID: <235147.c2608037227@nixpkgs.nixlore.dev>
In-Reply-To: <235147@nixpkgs.nixlore.dev>
References: <235147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235147#issuecomment-2608037227
X-GitHub-Login: h3ndrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And still an issue with 0.12.3 and 0.12.4

The patch works. I think we should add that to the package. Are we making anything worse, if the recommended default config also grants nginx all permissions, by running it as the same user? I mean as is, this is kind of unusable... Or does it work in some scenarios?
