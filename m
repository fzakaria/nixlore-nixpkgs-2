From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 12:31:50 +0000
Message-ID: <108625.c756088856@nixpkgs.nixlore.dev>
In-Reply-To: <108625@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#issuecomment-756088856
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few conventions that we use would include calling `extraOptions` `settings`, using `(pkgs.formats.ini {}).format` for `settings.type`, using `(pkgs.formats.ini {}).generate` to generate to configuration file, and using `mkMerge` when appropriate. As mentioned, please see RFC42 for details.
