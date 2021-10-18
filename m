From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: crash loop on start inside vmware guest
Date: Mon, 18 Oct 2021 11:57:49 +0000
Message-ID: <140513.c945690458@nixpkgs.nixlore.dev>
In-Reply-To: <140513@nixpkgs.nixlore.dev>
References: <140513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140513#issuecomment-945690458
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry again I don't have new ideas currently, if you still perfer Pantheon, maybe just don't use their greeter for now.

```nix
services.xserver.displayManager.lightdm.greeters.pantheon.enable = false;
```

Looking through https://github.com/elementary/greeter/compare/5.0.4...6.0.1 I was not able to find something what can break the greeter yet.
