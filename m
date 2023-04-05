From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: 1.8.1 -> 1.9.0
Date: Wed, 05 Apr 2023 02:17:32 +0000
Message-ID: <220974.r1372037773@nixpkgs.nixlore.dev>
In-Reply-To: <220974@nixpkgs.nixlore.dev>
References: <220974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220974#pullrequestreview-1372037773
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

oh, jellyfin-media-player specifies

```nix
platforms = [ "x86_64-linux" "x86_64-darwin" ];
```

i.e. aarch64-darwin is already not supported. and the x86_64-darwin build is broken in master today because of the dependency on qtwebengine (see my earlier comment). so the only platform we need to test this PR for is x86_64-linux, which i can attest works.

✅

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
