From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: use 5.15 LTS for certain packages
Date: Sun, 24 Apr 2022 07:38:04 +0000
Message-ID: <170061.c1107781094@nixpkgs.nixlore.dev>
In-Reply-To: <170061@nixpkgs.nixlore.dev>
References: <170061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170061#issuecomment-1107781094
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra checks
```
hydra-check  --channel=master nixnote2 colmap librecad mendeley qlandkartegt golden-cheetah wpsoffice
Build Status for nixnote2.x86_64-linux on master
✖ (Failed) nixnote2-2.0.2 from 2022-04-18 - https://hydra.nixos.org/build/173978815

Last Builds:
✔ nixnote2-2.0.2 from 2022-04-12 - https://hydra.nixos.org/build/173483851
✔ nixnote2-2.0.2 from 2022-04-05 - https://hydra.nixos.org/build/172216848
✔ nixnote2-2.0.2 from 2022-03-26 - https://hydra.nixos.org/build/171121147
✔ nixnote2-2.0.2 from 2022-03-20 - https://hydra.nixos.org/build/169967939
✖ (Cancelled) nixnote2-2.0.2 from 2022-03-18 - https://hydra.nixos.org/build/169458743
✔ nixnote2-2.0.2 from 2022-02-12 - https://hydra.nixos.org/build/167216472
✔ nixnote2-2.0.2 from 2022-02-11 - https://hydra.nixos.org/build/167041297
✔ nixnote2-2.0.2 from 2022-02-02 - https://hydra.nixos.org/build/166305216
✔ nixnote2-2.0.2 from 2022-01-28 - https://hydra.nixos.org/build/165695301
Build Status for colmap.x86_64-linux on master
✖ (Failed) colmap-3.7 from 2022-04-23 - https://hydra.nixos.org/build/174133345

Last Builds:
✖ (Failed) colmap-3.7 from 2022-04-18 - https://hydra.nixos.org/build/174038219
✔ colmap-3.7 from 2022-04-12 - https://hydra.nixos.org/build/173478228
✔ colmap-3.7 from 2022-04-05 - https://hydra.nixos.org/build/172308601
✔ colmap-3.7 from 2022-03-27 - https://hydra.nixos.org/build/171103685
✔ colmap-3.7 from 2022-03-16 - https://hydra.nixos.org/build/169525853
✔ colmap-3.7 from 2022-02-20 - https://hydra.nixos.org/build/167773807
✔ colmap-3.6 from 2022-02-16 - https://hydra.nixos.org/build/167603460
✔ colmap-3.6 from 2022-02-11 - https://hydra.nixos.org/build/167036426
✔ colmap-3.6 from 2022-02-02 - https://hydra.nixos.org/build/166248696
Build Status for librecad.x86_64-linux on master
✖ (Failed) librecad-2.2.0-rc2 from 2022-04-24 - https://hydra.nixos.org/build/174117474

Last Builds:
✖ (Failed) librecad-2.2.0-rc2 from 2022-04-18 - https://hydra.nixos.org/build/174025273
✔ librecad-2.2.0-rc2 from 2022-04-12 - https://hydra.nixos.org/build/173461201
✔ librecad-2.2.0-rc2 from 2022-04-05 - https://hydra.nixos.org/build/172265701
✔ librecad-2.2.0-rc2 from 2022-03-26 - https://hydra.nixos.org/build/171116468
✔ librecad-2.2.0-rc2 from 2022-03-19 - https://hydra.nixos.org/build/169538451
✔ librecad-2.2.0-rc2 from 2022-02-11 - https://hydra.nixos.org/build/167079871
✔ librecad-2.2.0-rc2 from 2022-02-03 - https://hydra.nixos.org/build/166264275
✖ (Cancelled) librecad-2.2.0-rc2 from 2022-02-02 - https://hydra.nixos.org/build/166208246
✔ librecad-2.2.0-rc2 from 2022-01-25 - https://hydra.nixos.org/build/165477708
Build Status for mendeley.x86_64-linux on master
⚠ This job is not a member of the latest evaluation of its jobset. This means it was removed or had an evaluation error.
Build Status for qlandkartegt.x86_64-linux on master
✖ (Failed) qlandkartegt-1.8.1 from 2022-04-23 - https://hydra.nixos.org/build/174143846

Last Builds:
✖ (Failed) qlandkartegt-1.8.1 from 2022-04-18 - https://hydra.nixos.org/build/173942951
✔ qlandkartegt-1.8.1 from 2022-04-12 - https://hydra.nixos.org/build/173440121
✔ qlandkartegt-1.8.1 from 2022-04-12 - https://hydra.nixos.org/build/173370753
✔ qlandkartegt-1.8.1 from 2022-04-10 - https://hydra.nixos.org/build/172965666
✔ qlandkartegt-1.8.1 from 2022-04-07 - https://hydra.nixos.org/build/172570193
✔ qlandkartegt-1.8.1 from 2022-04-06 - https://hydra.nixos.org/build/172292003
✔ qlandkartegt-1.8.1 from 2022-04-04 - https://hydra.nixos.org/build/171893126
✔ qlandkartegt-1.8.1 from 2022-04-03 - https://hydra.nixos.org/build/171883369
✔ qlandkartegt-1.8.1 from 2022-03-31 - https://hydra.nixos.org/build/171253824
Build Status for golden-cheetah.x86_64-linux on master
✖ (Dependency failed) golden-cheetah-3.6-DEV2111 from 2022-04-18 - https://hydra.nixos.org/build/174007119

Last Builds:
✔ golden-cheetah-3.6-DEV2111 from 2022-04-13 - https://hydra.nixos.org/build/173431329
✔ golden-cheetah-3.6-DEV2111 from 2022-04-12 - https://hydra.nixos.org/build/173371559
✔ golden-cheetah-3.6-DEV2111 from 2022-04-05 - https://hydra.nixos.org/build/172229271
✔ golden-cheetah-3.6-DEV2111 from 2022-04-05 - https://hydra.nixos.org/build/171842916
✖ (Cancelled) golden-cheetah-3.6-DEV2111 from 2022-04-02 - https://hydra.nixos.org/build/171835823
✔ golden-cheetah-3.6-DEV2111 from 2022-03-28 - https://hydra.nixos.org/build/171123704
✔ golden-cheetah-3.6-DEV2111 from 2022-03-20 - https://hydra.nixos.org/build/170385224
✖ (Cancelled) golden-cheetah-3.6-DEV2111 from 2022-03-20 - https://hydra.nixos.org/build/170019978
✖ (Cancelled) golden-cheetah-3.6-DEV2111 from 2022-03-18 - https://hydra.nixos.org/build/169785140
Build Status for wpsoffice.x86_64-linux on master
⚠ This job is not a member of the latest evaluation of its jobset. This means it was removed or had an evaluation error.
```
Ping at Maintainers:
@htr
@peterhoeg
@lebastr
@Kiwi
@viric
@dtzWill
@sikmir
@sander
@th0rgal
