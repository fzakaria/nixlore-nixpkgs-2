From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Sun, 05 Sep 2021 17:42:10 +0000
Message-ID: <116493.c913196631@nixpkgs.nixlore.dev>
In-Reply-To: <116493@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#issuecomment-913196631
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@livnev sure! Please clarify which part of the [release notes](https://nixos.org/manual/nixos/stable/release-notes.html#sec-release-21.05) need additional explanation so others can benefit.

You're looking for this in your `configuration.nix`:
```
  environment.systemPackages = [
    (pkgs.kodi.withPackages (p: with p; [
      inputstream-adaptive
    ]))
  ];
```
