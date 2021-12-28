From: "isFakeAccount" <isFakeAccount@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'Teamviewer' terminated by Segmentation fault (core dumped)
Date: Tue, 28 Dec 2021 07:14:42 +0000
Message-ID: <151784.c1001905931@nixpkgs.nixlore.dev>
In-Reply-To: <151784@nixpkgs.nixlore.dev>
References: <151784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151784#issuecomment-1001905931
X-GitHub-Login: isFakeAccount
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jraygauthier I was able to solve this issue by using nixGL. So instead I run the command 

```
nixGL teamviewer
```

Though I have been able to figure out how to start the daemon. I have the following line in my `~/.config/nixpkgs/config.nix`
```
{
  services.teamviewer.enable = true;
}

```

I am not sure what else I need.
