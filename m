From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/speechd: init module
Date: Sat, 18 Jul 2020 12:56:15 +0000
Message-ID: <93416.c660479348@nixpkgs.nixlore.dev>
In-Reply-To: <93416@nixpkgs.nixlore.dev>
References: <93416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93416#issuecomment-660479348
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar would you implement the options just like the package?

```
services.speechd.withFlite = true;
services.speechd.withEspeak = true;
services.speechd.withPico = true;
```

Do we need more options like config file?
