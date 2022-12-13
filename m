From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Tue, 13 Dec 2022 11:09:48 +0000
Message-ID: <175649.c1348209337@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1348209337
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or, probably better, just check that `env` is an associative array:

```bash
if [[ ${env@a} == *A* ]]; then ...; fi
```

(requires Bash 5+, can we assume that?)
