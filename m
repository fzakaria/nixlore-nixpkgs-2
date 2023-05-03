From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-websocket: init at 4.9.1-compat
Date: Wed, 03 May 2023 18:48:31 +0000
Message-ID: <229624.r1411582205@nixpkgs.nixlore.dev>
In-Reply-To: <229624@nixpkgs.nixlore.dev>
References: <229624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229624#pullrequestreview-1411582205
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to work OK for me: 
![image](https://user-images.githubusercontent.com/130903/236014445-fe29aab2-9626-4e22-bfc9-828035b73fe7.png)

```
  programs.obs-studio.enable = true;
  programs.obs-studio.plugins = with pkgs; [
    obs-studio-plugins.obs-websocket
  ];
```

Reviewed-by: Hoverbear <Hoverbear@users.noreply.github.com>
