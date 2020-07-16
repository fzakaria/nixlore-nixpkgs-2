From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hwi: init at 1.1.2
Date: Thu, 16 Jul 2020 00:39:10 +0000
Message-ID: <93182.r449432034@nixpkgs.nixlore.dev>
In-Reply-To: <93182@nixpkgs.nixlore.dev>
References: <93182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93182#pullrequestreview-449432034
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

noticed that hwi is exposed, is this normally used a python application? if so, please expose the command in `all-packages.nix`

```
  hwi = with python3Packages; toPythonApplication hwi;
```
