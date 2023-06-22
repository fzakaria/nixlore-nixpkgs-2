From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lemmy
Date: Thu, 22 Jun 2023 21:33:56 +0000
Message-ID: <101777.c1603345056@nixpkgs.nixlore.dev>
In-Reply-To: <101777@nixpkgs.nixlore.dev>
References: <101777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101777#issuecomment-1603345056
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream doesnt support reading only secrets from file paths. What we could do for the config file, is we could also supply a path for the config that would contain the full config comoletly encrypted. Its not ideal but its the best we could do until upstream changes.
Ive never contacted the upstream repo, would you be willing to drive the conversation ? (That secrets could be read from path rather than just strings)
