From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Thu, 09 Sep 2021 10:58:23 +0000
Message-ID: <125404.c915982192@nixpkgs.nixlore.dev>
In-Reply-To: <125404@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#issuecomment-915982192
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated `parsedmarc` to the latest version, `7.0.1` and resolved the conflict. Unfortunately, an update to the `python3Packages.elasticsearch` package broke compatibility with the OSS version of `elasticsearch`, which is used by the tests, and would need to be reverted for them to pass again. I've opened  #137174 to do so.
