From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/languagetool: fix startup configuration option
Date: Thu, 03 Nov 2022 14:47:15 +0000
Message-ID: <198631.r1167056669@nixpkgs.nixlore.dev>
In-Reply-To: <198631@nixpkgs.nixlore.dev>
References: <198631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198631#pullrequestreview-1167056669
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is correct, and can be verified by running
```sh
$(nix build nixpkgs\#languagetool --no-link --print-out-paths)/bin/languagetool-http-server --help
```
giving the output
```
Usage: HTTPServer [--config propertyFile] [--port|-p port] [--public]
  --config FILE  a Java property file (one key=value entry per line) with values for:
```

Reviewed-by: CRTified <CRTified@users.noreply.github.com>
