From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs and vscodium-fhs crash on execution for non-NixOS
Date: Wed, 13 Apr 2022 09:38:19 +0000
Message-ID: <168431.c1097814064@nixpkgs.nixlore.dev>
In-Reply-To: <168431@nixpkgs.nixlore.dev>
References: <168431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168431#issuecomment-1097814064
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow. Thanks for the detailed report. It's quite telling that we have `vscodium-fhs` since some time now already, and haven't been aware of the bug. `nixpkgs` development seems NixOS-biased, as all the integration tests are NixOS AFAIK. Maybe we should have some integration tests with other OSes as well.

In this case, for nearly all non-NixOS Linux distros, one should use `vscodium` instead of `vscodium-fhs`, since the sole purpose of `vscodium-fhs` is to mimick the existence of the Linux File Hierarchy Standard, which is given in most other distros. So I'm not quite sure whether this issue is going to be resolved any time soon.
