From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.adblock: init at 0.4.0
Date: Sun, 03 Jan 2021 01:41:03 +0000
Message-ID: <108271.r560664250@nixpkgs.nixlore.dev>
In-Reply-To: <108271@nixpkgs.nixlore.dev>
References: <108271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108271#pullrequestreview-560664250
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you also add support for the `updateScript`? This makes it easy to upgrade it in future.

I believe:

```nix
  passthru = {
    updateScript = nix-update-script {
      attrPath = pname;
    };
  };
```

Should do the trick.
