From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Tue, 04 Jul 2023 08:04:27 +0000
Message-ID: <187032.c1619743053@nixpkgs.nixlore.dev>
In-Reply-To: <187032@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032#issuecomment-1619743053
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build gets stuck on linux. But here are some of the failures
```
  ├─ ⚠ pacup failed with exit code 1 after ⏱ 7s in installPhase
┃    ├─ ⚠ python3.10-returns-0.20.0 failed with exit code 1 after ⏱ 20m43s in pytestCheckPhase
┃    ├─ ⚠ matrix-synapse-1.86.0 failed with exit code 1 after ⏱ 12m25s in installCheckPhase
┃    ├─ ⚠ python3.10-qcodes-0.38.1 failed with exit code 1 after ⏱ 17m44s in pytestCheckPhase
┃    ├─ ⚠ python3.10-spyder-5.4.2 failed with exit code 1 after ⏱ 36s in installPhase
┃    ├─ ⚠ python3.10-numpyro-0.11.0 failed with exit code 139 after ⏱ 21m48s in pytestCheckPhase
┃    ├─ ⚠ python3.10-nbconflux-0.7.0 failed with exit code 1 after ⏱ 2s in buildPhase
┃    ├─ ⚠ python3.10-ocrmypdf-14.2.1 failed with exit code 1 after ⏱ 6m12s in pytestCheckPhase
┃    ├─ ⚠ python3.10-datasette-0.64.3 failed with exit code 1 after ⏱ 1m33s in pytestCheckPhase
┃    ├─ ⚠ conan-2.0.5 failed with exit code 1 after ⏱ 12m18s in pytestCheckPhase
┃    ├─ ⚠ python3.11-camelot-py-0.11.0 failed with exit code 1 after ⏱ 1s in buildPhase
```

the build is stuck for me on the following
```
 manim-0.16.0.post0 (pytestCheckPhase) ⏱ 3h27m40s
┃    ├─ ⏵ python3.10-tables-3.8.0 (installCheckPhase) ⏱ 3h48m14s
┃    ├─ ⏵ python3.10-stim-1.9.0 (buildPhase) ⏱ 4h2m42s
┃    ├─ ⏵ python3.10-pytorch-metric-learning-2.2.0 (pytestCheckPhase) ⏱ 4h5m52s
┃    ├─ ⏵ python3.10-botorch-0.8.5 (pytestCheckPhase) ⏱ 4h14m21s
┃    ├─ ⏵ miopen-5.4.2 (buildPhase) ⏱ 4h53m32s
```
