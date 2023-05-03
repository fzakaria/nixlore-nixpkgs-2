From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-3d-effect: init at 0.0.2
Date: Wed, 03 May 2023 17:38:51 +0000
Message-ID: <228402.r1411422391@nixpkgs.nixlore.dev>
In-Reply-To: <228402@nixpkgs.nixlore.dev>
References: <228402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228402#pullrequestreview-1411422391
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems to be working ok for me! 
![image](https://user-images.githubusercontent.com/130903/235999691-b3ca5dd0-4a21-4e99-a30c-5ad309ed8952.png)


```
  programs.obs-studio.enable = true;
  programs.obs-studio.plugins = with pkgs; [
    obs-studio-plugins.obs-3d-effect
  ];
```

Reviewed-by: Hoverbear <Hoverbear@users.noreply.github.com>
