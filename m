From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell_gpt: init at 0.7.3
Date: Tue, 28 Mar 2023 15:04:11 +0000
Message-ID: <222240.c1487064351@nixpkgs.nixlore.dev>
In-Reply-To: <222240@nixpkgs.nixlore.dev>
References: <222240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222240#issuecomment-1487064351
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! feel free to ping me for updates!

also, pro tip, if you add the following to the package, the nix bot will take care of updates for you
```
  passthru = {
    updateScript = nix-update-script { };
  };
```
(optional whenever you have a moment).
