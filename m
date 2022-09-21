From: "boozedog" <boozedog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin 6.12 failed to build
Date: Wed, 21 Sep 2022 14:46:02 +0000
Message-ID: <191511.c1253818029@nixpkgs.nixlore.dev>
In-Reply-To: <191511@nixpkgs.nixlore.dev>
References: <191511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191511#issuecomment-1253818029
X-GitHub-Login: boozedog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador OK I got it working for now by changing my `flake.nix` as follows:

```
nixpkgs.url = "github:gador/nixpkgs/e5061559f3a7cc1382e980c5c35126725cb965a7";
```

Please let me know if that's a terrible idea in your opinion ...
