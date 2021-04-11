From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozjpeg: 3.3.1 -> 4.0.3
Date: Sun, 11 Apr 2021 14:09:43 +0000
Message-ID: <119117.c817314108@nixpkgs.nixlore.dev>
In-Reply-To: <119117@nixpkgs.nixlore.dev>
References: <119117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119117#issuecomment-817314108
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think we can patch with https://github.com/mozilla/mozjpeg/commit/9c78a04df4e44ef6487eee99c42583 for 20.09. It is `mozjpeg`'s port of https://github.com/libjpeg-turbo/libjpeg-turbo/commit/9c78a04df4e44ef6487eee99c4258397f4fdca55.

`mozjpeg`'s repo is a *mess* FWIW. This commit is apparently included in a `2.0.3` tag, which seems to bear no relation to any actual "2.0.3" release.
