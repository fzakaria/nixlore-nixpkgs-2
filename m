From: "leolavaur" <leolavaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Providing Nix / TeXLive dependencies with a custom LaTeX package
Date: Mon, 06 Feb 2023 20:27:54 +0000
Message-ID: <213632.c1419706181@nixpkgs.nixlore.dev>
In-Reply-To: <213632@nixpkgs.nixlore.dev>
References: <213632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213632#issuecomment-1419706181
X-GitHub-Login: leolavaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much @erooke ! I managed to reproduce your approach, even though I'm not sure to understand it fully. Would you mind to elaborate a bit on the following?

```nix
lib.lists.foldr (a: b: a.pkgs ++ b) [pkg] [
        memoir
        biber
        biblatex
      ];
```

While it solves my problem, I'd like to let this issue open while we do not have a proper documentation on the subject.
