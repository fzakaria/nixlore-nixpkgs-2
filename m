From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-transition-table: init at 0.2.6
Date: Wed, 03 May 2023 17:23:31 +0000
Message-ID: <228396.r1411398256@nixpkgs.nixlore.dev>
In-Reply-To: <228396@nixpkgs.nixlore.dev>
References: <228396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228396#pullrequestreview-1411398256
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

![image](https://user-images.githubusercontent.com/130903/235993574-80079da5-df16-422a-b7f3-fa61cbbd5f3c.png)

```
  programs.obs-studio.enable = true;
  programs.obs-studio.plugins = with pkgs; [
    obs-studio-plugins.obs-transition-table
  ];
```

Seems to work ok for me on x86_linux!

Reviewed-by: Hoverbear <Hoverbear@users.noreply.github.com>
