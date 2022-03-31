From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run pytest tests in parallel for dm-haiku, optax, tensorflow-datasets, flax
Date: Thu, 31 Mar 2022 12:15:56 +0000
Message-ID: <166163.c1084503603@nixpkgs.nixlore.dev>
In-Reply-To: <166163@nixpkgs.nixlore.dev>
References: <166163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166163#issuecomment-1084503603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This sounds like a good idea. A quick search turned up 41 files that contain "pytest-xdist" but not "pytestFlagsArray":

We get a setupHook for it so we don't need to track those down anymore.
