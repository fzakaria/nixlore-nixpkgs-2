From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: add plugin support
Date: Sun, 09 Jul 2023 12:36:12 +0000
Message-ID: <240521.c1627703897@nixpkgs.nixlore.dev>
In-Reply-To: <240521@nixpkgs.nixlore.dev>
References: <240521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240521#issuecomment-1627703897
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Janik-Haag, noob question, how do I build the package `jetbrains.plugins.addPlugins jetbrains.phpstorm [ "github-copilot" ]`?
`nix-build '<nixpkgs>' -A jetbrains.plugins.addPlugins jetbrains.phpstorm [ "github-copilot" ]` didn't work, of course 😅
