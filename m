From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.altair: 4.2.2 -> 5.0.1
Date: Sun, 06 Aug 2023 03:01:28 +0000
Message-ID: <237915.c1666690170@nixpkgs.nixlore.dev>
In-Reply-To: <237915@nixpkgs.nixlore.dev>
References: <237915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237915#issuecomment-1666690170
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting consistent failures of
```
FAILED tests/vegalite/v5/test_params.py::test_selection_deprecation - Deprecati
onWarning: jsonschema.RefResolver is deprecated as of v4.18.0, in
```
on linux-x86_64

just saying in case someone is interested.
