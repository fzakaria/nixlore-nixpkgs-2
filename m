From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] segger-jlink: init at 7.20
Date: Wed, 14 Jul 2021 06:17:35 +0000
Message-ID: <121601.c879623967@nixpkgs.nixlore.dev>
In-Reply-To: <121601@nixpkgs.nixlore.dev>
References: <121601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121601#issuecomment-879623967
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m getting a syntax error when building:

```
error: syntax error, unexpected ASSERT

       at /tmp/nixpkgs/pkgs/development/tools/misc/segger-jlink/default.nix:39:3:

           38|
           39|   assert !acceptLicense -> throw ''
             |   ^
           40|     Use of the "SEGGER JLink Software and Documentation pack" requires the
```

Anyway, isn’t [`requireFile`](https://github.com/NixOS/nixpkgs/blob/3e0ce8c5d478d06b37a4faa7a4cc8642c6bb97de/pkgs/build-support/trivial-builders.nix#L471-L491) the usual way to handle this sort of license thing?
