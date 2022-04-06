From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDicts: fix cross compilation
Date: Wed, 06 Apr 2022 14:40:00 +0000
Message-ID: <167540.c1090350527@nixpkgs.nixlore.dev>
In-Reply-To: <167540@nixpkgs.nixlore.dev>
References: <167540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167540#issuecomment-1090350527
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 167540` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper

  25 packages built:

- hunspellDicts.de-at (hunspellDicts.de_AT)
- hunspellDicts.de-ch (hunspellDicts.de_CH)
- hunspellDicts.de-de (hunspellDicts.de_DE)
- hunspellDicts.es-any (hunspellDicts.es_ANY)
- hunspellDicts.es-ar (hunspellDicts.es_AR)
- hunspellDicts.es-bo (hunspellDicts.es_BO)
- hunspellDicts.es-cl (hunspellDicts.es_CL)
- hunspellDicts.es-co (hunspellDicts.es_CO)
- hunspellDicts.es-cr (hunspellDicts.es_CR)
- hunspellDicts.es-cu (hunspellDicts.es_CU)
- hunspellDicts.es-do (hunspellDicts.es_DO)
- hunspellDicts.es-ec (hunspellDicts.es_EC)
- hunspellDicts.es-es (hunspellDicts.es_ES)
- hunspellDicts.es-gt (hunspellDicts.es_GT)
- hunspellDicts.es-hn (hunspellDicts.es_HN)
- hunspellDicts.es-mx (hunspellDicts.es_MX)
- hunspellDicts.es-ni (hunspellDicts.es_NI)
- hunspellDicts.es-pa (hunspellDicts.es_PA)
- hunspellDicts.es-pe (hunspellDicts.es_PE)
- hunspellDicts.es-pr (hunspellDicts.es_PR)
- hunspellDicts.es-py (hunspellDicts.es_PY)
- hunspellDicts.es-sv (hunspellDicts.es_SV)
- hunspellDicts.es-uy (hunspellDicts.es_UY)
- hunspellDicts.es-ve (hunspellDicts.es_VE)
- ibus-engines.typing-booster
