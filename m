From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Updates
Date: Sun, 03 Jan 2021 01:51:37 +0000
Message-ID: <108261.r560664439@nixpkgs.nixlore.dev>
In-Reply-To: <108261@nixpkgs.nixlore.dev>
References: <108261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108261#pullrequestreview-560664439
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR. The first commit need some love and while on that, would you be willing to add auto-update support?

Maybe:
```nix
  passthru = {
    updateScript = nix-update-script {
      attrPath = pname;
    };
  };
```

On the nix files do the trick.
