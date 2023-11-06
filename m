From: "IceAsteroid" <IceAsteroid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty-0.30.1/lib/kitty/terminfo: command not found
Date: Mon, 06 Nov 2023 10:50:19 +0000
Message-ID: <260427.c1794548912@nixpkgs.nixlore.dev>
In-Reply-To: <260427@nixpkgs.nixlore.dev>
References: <260427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260427#issuecomment-1794548912
X-GitHub-Login: IceAsteroid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to further explain for specific options to be disabled, in this case, it's no-sudo, the format should look like this:

```shell_integration no-sudo```

To disable shell integration completely:
```shell_integration disabled```
