From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk11: add src.zip for IDEs
Date: Sat, 19 Sep 2020 13:02:53 +0000
Message-ID: <95081.c695210654@nixpkgs.nixlore.dev>
In-Reply-To: <95081@nixpkgs.nixlore.dev>
References: <95081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95081#issuecomment-695210654
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's already there in the `lib/openjdk/lib` directory:
```
-r--r--r-- 2 root root 62M Jan  1  1970 /nix/store/0g6r8xlf5fshi23f64mrzabx3s042xaz-openjdk-11.0.8+10/lib/openjdk/lib/src.zip
```

We could add an extra symlink (without size increase).  But I believe you can also set intellij to use `../lib/openjdk` as java home.
