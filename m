From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing GNOME Circle apps
Date: Thu, 08 Dec 2022 13:03:39 +0000
Message-ID: <195280.c1342704524@nixpkgs.nixlore.dev>
In-Reply-To: <195280@nixpkgs.nixlore.dev>
References: <195280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195280#issuecomment-1342704524
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following might be the simplest if `fetchFromGitLab` is used and there are e.g. `cargoDeps`:

```nix
passthru.updateScript = nix-update-script { };
```
