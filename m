From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 17 Aug 2023 15:25:00 +0000
Message-ID: <225513.c1682480882@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1682480882
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[aarch64-linux], but on nix-on-droid, which might be corner-case, so it's more for reference (just thought I'd try with this PR as well as my problem persists for a longer time already):

```consoleSession
nix run github:NixOS/nixpkgs/pull/225513/merge#julia_19-bin
```
In the repl I can do nothing it seems to run some unwanted endless loop and can only be left via CTRL-C.
