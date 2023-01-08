From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Sun, 08 Jan 2023 12:59:54 +0000
Message-ID: <208964.c1374830774@nixpkgs.nixlore.dev>
In-Reply-To: <208964@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#issuecomment-1374830774
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I did
```nix
ESBUILD_BINARY_PATH = "${lib.getExe esbuild}";
```
, the build is failing because Node.js wants a different version of esbuild. You can't specify an earlier version, right?
