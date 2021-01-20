From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/chromium: Add ungoogled-chromium and Google Chrome
Date: Wed, 20 Jan 2021 19:00:50 +0000
Message-ID: <110198.c763863741@nixpkgs.nixlore.dev>
In-Reply-To: <110198@nixpkgs.nixlore.dev>
References: <110198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110198#issuecomment-763863741
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI test for `tests.chromium` should unfortunately timeout because the latest Chromium update is not yet built/cached by Hydra but I just needed the other checks to pass anyway (mainly because I'm a bit concerned that the addition of Google Chrome might cause weird issues because of the unfree license but that case should be covered - and tbh ofborg usually doesn't catch these special-/edge-cases anyway :o).
