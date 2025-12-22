From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome language & locale settings are not applied
Date: Mon, 22 Dec 2025 20:35:01 +0000
Message-ID: <166913.c3684077570@nixpkgs.nixlore.dev>
In-Reply-To: <166913@nixpkgs.nixlore.dev>
References: <166913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166913#issuecomment-3684077570
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround you can set the following:

```nix
{
  environment.sessionVariables.LANG = lib.mkForce null;
}
```
