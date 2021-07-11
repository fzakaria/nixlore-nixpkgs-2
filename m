From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects,easyeffects: 5.0.3 -> 6.0.0
Date: Sun, 11 Jul 2021 16:43:51 +0000
Message-ID: <129564.c877830293@nixpkgs.nixlore.dev>
In-Reply-To: <129564@nixpkgs.nixlore.dev>
References: <129564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129564#issuecomment-877830293
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah no. I think GitHub links to "deleted" files don't work.

```
  preFixup = ''
    gappsWrapperArgs+=(
      --set LV2_PATH "${lib.makeSearchPath "lib/lv2" lv2Plugins}"
      --set LADSPA_PATH "${lib.makeSearchPath "lib/ladspa" ladspaPlugins}"
    )
  '';
```

I think at least the LV2 is still necessary.
