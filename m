From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expidus.file-manager: init at 0.1.2
Date: Fri, 07 Jul 2023 23:31:59 +0000
Message-ID: <237660.c1626359455@nixpkgs.nixlore.dev>
In-Reply-To: <237660@nixpkgs.nixlore.dev>
References: <237660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237660#issuecomment-1626359455
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, it still says the reference isn't allowed but I don't see this on my local machine.
```
$ nix eval '.#legacyPackages.x86_64-linux.flutter.unwrapped.outPath'
"/nix/store/6pzqx3mzr7yirgdqsn2v907z15pd30g7-flutter-3.10.0-unwrapped"

$ grep -r "/nix/store/6pzqx3mzr7yirgdqsn2v907z15pd30g7-flutter-3.10.0-unwrapped" result-debug/app.linux-x64.symbols
FAIL: 1

$ grep -r "/nix/store/6pzqx3mzr7yirgdqsn2v907z15pd30g7-flutter-3.10.0-unwrapped" result/
FAIL: 1
```
