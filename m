From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-vintage-filter: init at 1.0.0
Date: Wed, 03 May 2023 18:44:19 +0000
Message-ID: <228502.r1411575889@nixpkgs.nixlore.dev>
In-Reply-To: <228502@nixpkgs.nixlore.dev>
References: <228502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228502#pullrequestreview-1411575889
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to work ok for me on x86_64-linux!

![image](https://user-images.githubusercontent.com/130903/236013521-171144b3-1151-48bc-8410-5e064a576406.png)

```
  programs.obs-studio.enable = true;
  programs.obs-studio.plugins = with pkgs; [
    obs-studio-plugins.obs-vintage-filter
  ];
```

Reviewed-by: Hoverbear <Hoverbear@users.noreply.github.com>
