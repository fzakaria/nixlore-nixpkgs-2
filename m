From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidStudioPackages.{stable,canary}: update
Date: Tue, 27 Sep 2022 18:53:17 +0000
Message-ID: <191940.c1259919815@nixpkgs.nixlore.dev>
In-Reply-To: <191940@nixpkgs.nixlore.dev>
References: <191940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191940#issuecomment-1259919815
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been some updates in the meanwhile. Feel free to incorporate them. I would use the suggest feature but I cannot find it.

```
  stableVersion = {
    version = "2021.3.1.16"; # "Android Studio Dolphin (2021.3.1)"
    sha256Hash = "GnJbWFeG9DuUQzbK9wM2BEbj9LXm4jQFf/Eh5Q75HZo=";
  };
  betaVersion = {
    version = "2022.1.1.11"; # "Android Studio Electic Eel (2022.1.1) Beta 1"
    sha256Hash = "YQ20VQME9bQ2vOI7RWfA00npewOL3D6y1dGgNnJXnHc=";
  };
  latestVersion = { # canary & dev
    version = "2022.2.1.2"; # "Android Studio Flamingo (2022.2.1) Canary 2"
    sha256Hash = "hlHlgyl9If2LH4aExpElx0rqmWeoFX+qx4w6RRb5e8U=";
  };
```

~Also, maybe ping the maintainers to get this merged.~ (nevermind)
