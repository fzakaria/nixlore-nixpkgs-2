From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 25 Feb 2023 15:08:43 +0000
Message-ID: <216245.c1445138900@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1445138900
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did have to manually configure the IR emitter, not sure there's a better alternative.

The next best thing I can imagine is having a `driverConfig` file in the `linux-enable-ir-emitter` module where you can put the generated file so you don't need to run the setup again on subsequent reinstalls/removals of the file.
