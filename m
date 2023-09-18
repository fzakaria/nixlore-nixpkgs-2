From: "duijf" <duijf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] poetry2nix: mark poetry insecure
Date: Mon, 18 Sep 2023 10:53:08 +0000
Message-ID: <254002.c1723172243@nixpkgs.nixlore.dev>
In-Reply-To: <254002@nixpkgs.nixlore.dev>
References: <254002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254002#issuecomment-1723172243
X-GitHub-Login: duijf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal repro: https://gist.github.com/duijf/d0455a67d4f6b37058de8406086ed388

Update: Ah. Apparently `poetry2nix` is also broken on `master`. This backport isn't the issue..
