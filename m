From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.path is very slow (20x slower hello package)
Date: Fri, 22 Sep 2023 08:44:19 +0000
Message-ID: <256640.c1731045828@nixpkgs.nixlore.dev>
In-Reply-To: <256640@nixpkgs.nixlore.dev>
References: <256640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256640#issuecomment-1731045828
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my usage I am basically now replacing pkgs.path with (builtins.toString inputs.nixpkgs) to get better performance.
