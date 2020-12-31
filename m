From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_4: add readline support
Date: Thu, 31 Dec 2020 14:27:08 +0000
Message-ID: <107885.c752972705@nixpkgs.nixlore.dev>
In-Reply-To: <107885@nixpkgs.nixlore.dev>
References: <107885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107885#issuecomment-752972705
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With @raboof 's help I was able to move the change into `interpreter.nix`, which is better suited. This way it is possible to disable readline support as well. In addition, all future lua versions will now use this as well and all older version's derivations should not even have changed.
