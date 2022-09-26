From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: set limits does not work in Gnome
Date: Mon, 26 Sep 2022 19:02:18 +0000
Message-ID: <176273.c1258477088@nixpkgs.nixlore.dev>
In-Reply-To: <176273@nixpkgs.nixlore.dev>
References: <176273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176273#issuecomment-1258477088
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am testing this configuration on Nixpkgs Unstable with KDE, and it also does not work:

``` nix
{
  security.pam.loginLimits = [
    {
      domain = "*";
      type = "soft";
      item = "nofile";
      value = "4096";
    }
  ];
}
```
