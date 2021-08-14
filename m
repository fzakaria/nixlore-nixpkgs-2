From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neo4j: resolve compgen dependency error
Date: Sat, 14 Aug 2021 14:45:32 +0000
Message-ID: <130857.c898903261@nixpkgs.nixlore.dev>
In-Reply-To: <130857@nixpkgs.nixlore.dev>
References: <130857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130857#issuecomment-898903261
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested and it seems the fix is working fine
```
[nix-shell:~/.cache/nixpkgs-review/pr-130857/results/neo4j/bin]$ neo4j version
neo4j 3.5.14
```

I'm curious about your opinion on the file redirection after the HEREDOC . I'm fine to merge both ways.
