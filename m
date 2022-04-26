From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration assertions
Date: Tue, 26 Apr 2022 20:49:54 +0000
Message-ID: <169820.c1110235867@nixpkgs.nixlore.dev>
In-Reply-To: <169820@nixpkgs.nixlore.dev>
References: <169820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169820#issuecomment-1110235867
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS is actually a tiny _converging_-style configuration management tool built on a declarative language and declarative build system, so this may explain the design choice to keep going despite failure. You don't want an issue in the activation script to block other aspects of the configuration that might fix the issue.

An option for pre-activation checks seems like a really good feature.
It should probably also be overridable with an option, in case the user gets stuck and understands the problem.
