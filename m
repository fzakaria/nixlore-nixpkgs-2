From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-command-source: init at 0.4.0
Date: Wed, 03 May 2023 17:50:39 +0000
Message-ID: <228411.r1411468109@nixpkgs.nixlore.dev>
In-Reply-To: <228411@nixpkgs.nixlore.dev>
References: <228411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228411#pullrequestreview-1411468109
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems to work ok for me!

![image](https://user-images.githubusercontent.com/130903/236002135-5cf89809-6399-4a6f-8b22-d272d087cc27.png)

```
  programs.obs-studio.enable = true;
  programs.obs-studio.plugins = with pkgs; [
    obs-studio-plugins.obs-command-source
  ];
```

Reviewed-by: Hoverbear <Hoverbear@users.noreply.github.com>
