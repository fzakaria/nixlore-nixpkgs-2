From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Fri, 01 Aug 2025 10:16:56 +0000
Message-ID: <146608.c3144041133@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-3144041133
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed because the majority of the feedback was negative. Which I don't quite understand, since at the core this is an opt-in feature with a single configuration file.

I work around this by running `nix-shell -p deadnix nixfmt-rfc-style shellcheck statix` and run each of them manually when I do nixpkgs development.
