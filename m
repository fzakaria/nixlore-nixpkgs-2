From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Fix the text rendering (some text was invisible)
Date: Thu, 22 Jul 2021 15:26:54 +0000
Message-ID: <131100.c885004085@nixpkgs.nixlore.dev>
In-Reply-To: <131100@nixpkgs.nixlore.dev>
References: <131100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131100#issuecomment-885004085
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Arch team uses these upstream patches as well so the build should succeed: https://github.com/archlinux/svntogit-packages/commit/0a33c5ddb3ed1f224b74d331ef9ab97fe6005bb4

Given the severity of the regression (Chromium is basically unusable) I'll merge this after CI finished the eval (since that only takes a few minutes anyway). I also started a local build but that'll take ~8h to finish (but I verified that at least the patches apply for both chromium and ungoogled-chromium, which is still at M91).
