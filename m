From: "BenceBakos" <BenceBakos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android SDK Tools broken: Cannot locate latest build tools
Date: Sun, 10 Dec 2023 16:56:29 +0000
Message-ID: <237721.c1849019885@nixpkgs.nixlore.dev>
In-Reply-To: <237721@nixpkgs.nixlore.dev>
References: <237721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237721#issuecomment-1849019885
X-GitHub-Login: BenceBakos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run into a problem regarding platform tools. 
I trited to install packages necessary to develop flutter for android (with devbox), but when I run `flutter doctor`, I get this error:
```
    ✗ cmdline-tools component is missing
      Run `path/to/sdkmanager --install "cmdline-tools;latest"`
```
just for reference, I installed these:
```
devbox global add openjdk11@latest android-tools@latest flutter@latest
```

I found this issue when I researched this issue, maybe you know what is the problem.
