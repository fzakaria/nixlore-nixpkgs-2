From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: config.wine.build referenced in all-packages but no module for it
Date: Wed, 24 Feb 2021 23:18:41 +0000
Message-ID: <114279.c785458163@nixpkgs.nixlore.dev>
In-Reply-To: <114279@nixpkgs.nixlore.dev>
References: <114279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114279#issuecomment-785458163
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the rarely-used *nixpkgs* configuration rather than the *NixOS* configuration, it might be able to be set by:
```nix
{
  config.nixpkgs.wine.build = "wineWow";
}
```
