From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-gradient-source: init at 0.3.1
Date: Wed, 03 May 2023 17:28:10 +0000
Message-ID: <228398.r1411405963@nixpkgs.nixlore.dev>
In-Reply-To: <228398@nixpkgs.nixlore.dev>
References: <228398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228398#pullrequestreview-1411405963
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to work ok for me!

![image](https://user-images.githubusercontent.com/130903/235995575-1e05011e-510c-4585-9395-318b4e44294c.png)

```
  programs.obs-studio.enable = true;
  programs.obs-studio.plugins = with pkgs; [
    obs-studio-plugins.obs-gradient-source
  ];
```

Reviewed-by: Hoverbear <Hoverbear@users.noreply.github.com>
