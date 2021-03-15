From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mastodon: not working 'tootctl media remove' in cron
Date: Mon, 15 Mar 2021 16:27:03 +0000
Message-ID: <116418.c799557231@nixpkgs.nixlore.dev>
In-Reply-To: <116418@nixpkgs.nixlore.dev>
References: <116418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116418#issuecomment-799557231
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen really add this example options:
```
  services.mastodon = {
  ...
    cleanup = {
      enable = true;
      mediaPruneDays = 30;
      previewCardsDays = 60;
      ...
    };
  ...
  };
```
