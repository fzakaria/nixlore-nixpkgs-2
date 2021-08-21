From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea ssh with a custom domain
Date: Sat, 21 Aug 2021 09:00:10 +0000
Message-ID: <135034.c903085875@nixpkgs.nixlore.dev>
In-Reply-To: <135034@nixpkgs.nixlore.dev>
References: <135034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135034#issuecomment-903085875
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following config:

``` nix
{
  services.gitea.extraConfig = ''
    [server]
    SSH_DOMAIN=git.mbosch.me
    SSH_PORT=2323
    START_SSH_SERVER=true
  '';
}
```

And I can clone repos via e.g. `ssh://gitea@git.mbosch.me:2323/ma27/coredump-exporter.git`
