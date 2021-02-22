From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add musescore
Date: Mon, 22 Feb 2021 14:53:14 +0000
Message-ID: <111643.c783430160@nixpkgs.nixlore.dev>
In-Reply-To: <111643@nixpkgs.nixlore.dev>
References: <111643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111643#issuecomment-783430160
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the test runs on aarch64 in principle, but the CI runners are strained and thus the sleep times are racy. I'll look into making the test more reliable with xdotool.
