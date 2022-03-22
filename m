From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Tue, 22 Mar 2022 02:08:53 +0000
Message-ID: <147388.c1074632348@nixpkgs.nixlore.dev>
In-Reply-To: <147388@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#issuecomment-1074632348
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sagikazarmark, a new release of argocd-autopilot is out, can you please test these points?

- update to 0.3.0, I got this shas on a Nix single user install in Ubuntu:

```
 sha256 = "sha256-tggE1T+oD/dJS9tD9xOExjhy+T1GDd0vwTerD3P2KvA=";
 vendorSha256 = "sha256-UqZB3PknZrcgClZjpuFr9iLu1netwauTg/LpWoIVB0I="; 
```

- add back commit + tag, so we can have a little standard between argo expressions (you can check https://github.com/NixOS/nixpkgs/pull/163522, once we create a updateScript we replicate it for both expressions)

- add myself as maintainer too
