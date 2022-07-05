From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mypy:_0.941_=E2=86=92_0.961?=
Date: Tue, 05 Jul 2022 22:45:58 +0000
Message-ID: <179842.c1175575804@nixpkgs.nixlore.dev>
In-Reply-To: <179842@nixpkgs.nixlore.dev>
References: <179842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179842#issuecomment-1175575804
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.gradient breakage seems unrelated to this merge request:

```
/build/gradient_statsd-1.0.1/dist /build/gradient_statsd-1.0.1
Processing ./gradient_statsd-1.0.1-py3-none-any.whl
Requirement already satisfied: idna>=2.8 in /nix/store/w32q8s0x2sbgxysk7bapla9a77n58l04-python3.10-idna-3.3/lib/python3.10/site-packages (from gradient-statsd==1.0.1) (3.3)
Requirement already satisfied: requests>=2.21.0 in /nix/store/szq65wdj43f5iql69kk15h6makj3g3yn-python3.10-requests-2.28.1/lib/python3.10/site-packages (from gradient-statsd==1.0.1) (2.28.1)
Requirement already satisfied: urllib3>=1.24.1 in /nix/store/x14lgddv4n4r81i1dj4y9a6ijv2kw39d-python3.10-urllib3-1.26.9/lib/python3.10/site-packages (from gradient-statsd==1.0.1) (1.26.9)
Requirement already satisfied: decorator>=4.3.2 in /nix/store/zzcbs7xgkf7nrfvpj02983g4193d69z6-python3.10-decorator-5.1.1/lib/python3.10/site-packages (from gradient-statsd==1.0.1) (5.1.1)
Requirement already satisfied: certifi>=2018.11.29 in /nix/store/i6airf1pvrqip3jg3wsg1ddfx24gg9aw-python3.10-certifi-2022.06.15/lib/python3.10/site-packages (from gradient-statsd==1.0.1) (2022.6.15)
Requirement already satisfied: datadog>=0.26.0 in /nix/store/9hzqss4gyqw7hxrd23iplcl0pgfh37fg-python3.10-datadog-0.44.0/lib/python3.10/site-packages (from gradient-statsd==1.0.1) (0.44.0)
ERROR: Could not find a version that satisfies the requirement chardet>=3.0.4 (from gradient-statsd) (from versions: none)
ERROR: No matching distribution found for chardet>=3.0.4

error: builder for '/nix/store/83c3klfp6s5s4z9m7f1v6j1yacwi6n60-python3.10-gradient_statsd-1.0.1.drv' failed with exit code 1;
```
