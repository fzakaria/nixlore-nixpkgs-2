From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpic: init at 1.0.0
Date: Sat, 29 Jul 2023 12:01:27 +0000
Message-ID: <246023.r1553270010@nixpkgs.nixlore.dev>
In-Reply-To: <246023@nixpkgs.nixlore.dev>
References: <246023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246023#pullrequestreview-1553270010
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please disable the check phase, since the app does not come with any.

```nix
  # no tests
  doCheck = false;
```
