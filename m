From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-ca: re-enable tests on darwin by enabling local networking
Date: Sun, 05 Sep 2021 08:21:00 +0000
Message-ID: <136722.c913108492@nixpkgs.nixlore.dev>
In-Reply-To: <136722@nixpkgs.nixlore.dev>
References: <136722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136722#issuecomment-913108492
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't `doCheck` need to be set to true as it's false by default?

AFAIK for `buildGoModule` the `doCheck` is set to `true` by default.
