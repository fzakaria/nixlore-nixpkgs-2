From: "OnlineInternautPMe" <OnlineInternautPMe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/regreet: greeter spans multiple monitors
Date: Sat, 15 Mar 2025 17:32:51 +0000
Message-ID: <226586.c2726812294@nixpkgs.nixlore.dev>
In-Reply-To: <226586@nixpkgs.nixlore.dev>
References: <226586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226586#issuecomment-2726812294
X-GitHub-Login: OnlineInternautPMe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe NixOS Search helps you. This config did the trick for me:
```
programs.regreet.cageArgs = {
    enable = true;
    cageArgs = [ "-m" "last" ];
};
```
I found it searching for this option in [NixOS Search](https://search.nixos.org/options?channel=24.11&show=programs.regreet.cageArgs&from=0&size=50&sort=relevance&type=packages&query=regreet)
