From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdk17_headless still installs Zulu v16 jdk on aarch64-darwin
Date: Wed, 13 Jul 2022 07:12:57 +0000
Message-ID: <145522.c1182851492@nixpkgs.nixlore.dev>
In-Reply-To: <145522@nixpkgs.nixlore.dev>
References: <145522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145522#issuecomment-1182851492
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #143836:

```shell
$ nix-shell -p jdk17_headless --command "java --version"
openjdk 17.0.3 2022-04-19 LTS
OpenJDK Runtime Environment Zulu17.34+19-CA (build 17.0.3+7-LTS)
OpenJDK 64-Bit Server VM Zulu17.34+19-CA (build 17.0.3+7-LTS, mixed mode, sharing)
```
