From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove Python2 dependencies from nixos/gnome
Date: Sat, 26 Mar 2022 20:30:37 +0000
Message-ID: <165868.c1079769523@nixpkgs.nixlore.dev>
In-Reply-To: <165868@nixpkgs.nixlore.dev>
References: <165868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165868#issuecomment-1079769523
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I thought we already did that. But apparently, we only removed it from GNOME Shell.

```
2019-08-25 18:52:38 -0400 391)       services.telepathy.enable = mkDefault true;
```

The telepathy service gets enabled by default on gnome, will change this PR to change that default, drop the new option, and add the release notes. Also pending running the tests on gnome-keyring.

Thanks for the input and context @jtojnar! :3
