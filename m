From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda fails to build Hello world
Date: Tue, 02 Mar 2021 18:28:50 +0000
Message-ID: <114787.c789118169@nixpkgs.nixlore.dev>
In-Reply-To: <114787@nixpkgs.nixlore.dev>
References: <114787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114787#issuecomment-789118169
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neosimsim It seems like the `-i` option also specifies the project root.

> I believe instead of the .agda-lib file you could also add standard-libary to $HOME/.agda/defaults.

Indeed, but `.agda-lib` is probably a better way, since it does not depend on user configuration.
