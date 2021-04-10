From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Fix the build (libva redefinition)
Date: Sat, 10 Apr 2021 12:21:40 +0000
Message-ID: <119003.c817128162@nixpkgs.nixlore.dev>
In-Reply-To: <119003@nixpkgs.nixlore.dev>
References: <119003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119003#issuecomment-817128162
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just kicked off a build, will report back.

Reporting back for @flokli, the build has apparently finished successfully:

```
$ nix-store --realise /nix/store/27m0db53d2sq1pn4fs3d23fclb7c87hd-chromium-89.0.4389.114.drv
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/9gfcmn7pqwdhjwcl6jilkmwm7iw8yd28-chromium-89.0.4389.114-sandbox
/nix/store/mmrzrwnn7974px169c2kw7jryphsmmri-chromium-89.0.4389.114
```
