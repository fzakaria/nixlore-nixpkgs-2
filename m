From: "plabadens" <plabadens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nnn fm plugins and icons feature
Date: Sun, 14 Mar 2021 19:02:57 +0000
Message-ID: <99822.c798960840@nixpkgs.nixlore.dev>
In-Reply-To: <99822@nixpkgs.nixlore.dev>
References: <99822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99822#issuecomment-798960840
X-GitHub-Login: plabadens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nnn seems to expect plugins in `$XDG_CONFIG_HOME/nnn/plugins`. This might work better as a home-manager module, maybe with the plugins themselves as an output of nixpkgs. I might take a look at this next week.
