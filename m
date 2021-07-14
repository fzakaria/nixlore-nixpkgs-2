From: "mz-pdm" <mz-pdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: Missing toolbar icons
Date: Wed, 14 Jul 2021 19:38:34 +0000
Message-ID: <130034.c880157514@nixpkgs.nixlore.dev>
In-Reply-To: <130034@nixpkgs.nixlore.dev>
References: <130034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130034#issuecomment-880157514
X-GitHub-Login: mz-pdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the question is what's different in your environment. I have KDE:

```
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
```

Does it work for anybody with KDE?
