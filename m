From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noisetorch: 0.5.2-beta -> 0.8.2
Date: Wed, 09 Sep 2020 12:42:35 +0000
Message-ID: <97530.c689537261@nixpkgs.nixlore.dev>
In-Reply-To: <97530@nixpkgs.nixlore.dev>
References: <97530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97530#issuecomment-689537261
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be pretty cool if I could have something like
```nix
{
  services.noisetorch = {
    enable = true;
    device = "alsa_output.<whatever>";
  };
}
```
in my configuration.nix. But I don't really know a lot about writing NixOS modules to do it myself (nor am I really that worried about it not being there).
