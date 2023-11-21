From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: init at 1.3.2
Date: Tue, 21 Nov 2023 14:01:13 +0000
Message-ID: <254716.c1820982235@nixpkgs.nixlore.dev>
In-Reply-To: <254716@nixpkgs.nixlore.dev>
References: <254716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254716#issuecomment-1820982235
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
all-packages.nix
347:  bazecor = callPackage ../applications/misc/bazecor { };
```

We already had bazecor, even in a newer version than this.

Now this merge broke the pkgs/by-name test.
