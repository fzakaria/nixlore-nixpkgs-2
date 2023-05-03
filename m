From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-shaderfilter: init at v1.22
Date: Wed, 03 May 2023 18:01:18 +0000
Message-ID: <228414.r1411511260@nixpkgs.nixlore.dev>
In-Reply-To: <228414@nixpkgs.nixlore.dev>
References: <228414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228414#pullrequestreview-1411511260
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to work ok for me!

![image](https://user-images.githubusercontent.com/130903/236004452-c6bc20a3-a7f9-4f2c-b091-d38da9d2eca4.png)


```
  programs.obs-studio.enable = true;
  programs.obs-studio.plugins = with pkgs; [
    obs-studio-plugins.obs-shaderfilter
  ];
```

Reviewed-by: Hoverbear <Hoverbear@users.noreply.github.com>
