From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add options to configure idmapd.conf
Date: Sun, 20 Sep 2020 14:38:57 +0000
Message-ID: <97616.c695794692@nixpkgs.nixlore.dev>
In-Reply-To: <97616@nixpkgs.nixlore.dev>
References: <97616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97616#issuecomment-695794692
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's nothing builtin for that. The best that can be done is to just filter out `null` values during string generation. Though in INI's case, `null` is also a valid value in INI files, so that might not be a great idea. There is [a PR](https://github.com/NixOS/nixpkgs/pull/63553) that adds a way to "unset" values, though I haven't looked into it much.
