From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipdate: fix dependency management
Date: Sat, 04 Jul 2020 16:32:44 +0000
Message-ID: <92277.c653786403@nixpkgs.nixlore.dev>
In-Reply-To: <92277@nixpkgs.nixlore.dev>
References: <92277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92277#issuecomment-653786403
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken pkgs are also broken on master, of course.

```
λ brh nixpkgs →  hydra python37Packages.accupy python37Packages.perfplot
********************************************************************************
Unstable:
Build Status for nixpkgs.python37Packages.accupy.x86_64-linux on unstable
✖ (Dependency failed) python3.7-accupy-0.3.1 from 2020-06-26 - https://hydra.nixos.org/build/123244897

Last Builds:
✖ (Dependency failed) python3.7-accupy-0.3.1 from 2020-06-20 - https://hydra.nixos.org/build/122656031
✖ (Dependency failed) python3.7-accupy-0.3.1 from 2020-06-19 - https://hydra.nixos.org/build/122605221
✔ python3.7-accupy-0.2.0 from 2020-06-15 - https://hydra.nixos.org/build/122277844
✔ python3.7-accupy-0.2.0 from 2020-06-11 - https://hydra.nixos.org/build/122061911
✔ python3.7-accupy-0.2.0 from 2020-05-29 - https://hydra.nixos.org/build/120806810
✖ (Failed) python3.7-accupy-0.2.0 from 2020-05-12 - https://hydra.nixos.org/build/119080690
✔ python3.7-accupy-0.2.0 from 2020-05-08 - https://hydra.nixos.org/build/118568342
✔ python3.7-accupy-0.2.0 from 2020-05-06 - https://hydra.nixos.org/build/118332511
✔ python3.7-accupy-0.2.0 from 2020-04-28 - https://hydra.nixos.org/build/117844444
Build Status for nixpkgs.python37Packages.perfplot.x86_64-linux on unstable
✖ (Dependency failed) python3.7-perfplot-0.5.0 from 2020-06-26 - https://hydra.nixos.org/build/123246398

Last Builds:
✖ (Dependency failed) python3.7-perfplot-0.5.0 from 2020-06-20 - https://hydra.nixos.org/build/122663005
✖ (Dependency failed) python3.7-perfplot-0.5.0 from 2020-06-19 - https://hydra.nixos.org/build/122623074
✔ python3.7-perfplot-0.5.0 from 2020-06-15 - https://hydra.nixos.org/build/122277932
✔ python3.7-perfplot-0.5.0 from 2020-06-11 - https://hydra.nixos.org/build/122075237
✔ python3.7-perfplot-0.5.0 from 2020-05-29 - https://hydra.nixos.org/build/120818863
✔ python3.7-perfplot-0.5.0 from 2020-05-12 - https://hydra.nixos.org/build/119082728
✔ python3.7-perfplot-0.5.0 from 2020-05-08 - https://hydra.nixos.org/build/118566487
✔ python3.7-perfplot-0.5.0 from 2020-05-06 - https://hydra.nixos.org/build/118335646
✔ python3.7-perfplot-0.5.0 from 2020-04-28 - https://hydra.nixos.org/build/117853164
********************************************************************************
Release 20.03:
Build Status for nixpkgs.python37Packages.accupy.x86_64-linux on 20.03
✔ python3.7-accupy-0.2.0 from 2020-06-28 - https://hydra.nixos.org/build/123314959
Build Status for nixpkgs.python37Packages.perfplot.x86_64-linux on 20.03
✔ python3.7-perfplot-0.5.0 from 2020-06-28 - https://hydra.nixos.org/build/123283298
```
