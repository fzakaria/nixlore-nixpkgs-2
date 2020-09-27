From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chruby-fish: init at 0.8.2
Date: Sun, 27 Sep 2020 21:49:04 +0000
Message-ID: <94345.c699692394@nixpkgs.nixlore.dev>
In-Reply-To: <94345@nixpkgs.nixlore.dev>
References: <94345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94345#issuecomment-699692394
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add makeWrapper to your buildInputs, and run `wrapProgram $out/bin/chruby-fish --set PATH ${chruby}/bin` in postInstall phase.

`chruby-fish`'s main resources are `share/chruby/{chruby,auto}.fish`. There is no executable, so it is impossible to do `wrapPropram` like this.

Is there anything else I can do?
