From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Wed, 24 Jun 2020 18:13:09 +0000
Message-ID: <91279.c648982838@nixpkgs.nixlore.dev>
In-Reply-To: <91279@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#issuecomment-648982838
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn Sorry to bother you, but it seems like `./Setup build` from `buildPhase` makes a `dist` folder... while `./Setup test` expects a `dist-newstyle` folder. Does it ring a bell to you ?

https://gist.github.com/GuillaumeDesforges/7da3253decd1e5b3ac8776cd0f184747

```
running tests
Running 1 test suites...
Test suite tests: RUNNING...
tests: dist-newstyle: getDirectoryContents:openDirStream: does not exist (No such file or directory)
Test suite tests: FAIL
```
