From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tempo: 1.4.1 -> 1.5.0
Date: Thu, 18 Aug 2022 05:33:11 +0000
Message-ID: <187223.r1076718650@nixpkgs.nixlore.dev>
In-Reply-To: <187223@nixpkgs.nixlore.dev>
References: <187223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187223#pullrequestreview-1076718650
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works.

While you're here, do you want to update the version variables too? (https://github.com/grafana/tempo/blob/f4175e5bc2f560ec3f84c9f6c5fb3d214e77dfa7/cmd/tempo/main.go#L40)
Currently tempo starts with:
```
msg="Starting Tempo" version="(version=, branch=, revision=)"
```
