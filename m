From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] geckodriver: 0.29.1 -> 0.30.0
Date: Wed, 02 Mar 2022 01:25:21 +0000
Message-ID: <162412.r897001370@nixpkgs.nixlore.dev>
In-Reply-To: <162412@nixpkgs.nixlore.dev>
References: <162412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162412#pullrequestreview-897001370
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commit LGTM
* [x] Builds via ``nix-review``, failures are the same as approved original PR (https://github.com/NixOS/nixpkgs/pull/153920#issuecomment-1008351929)

```
4 packages failed to build:
python38Packages.robotframework-selenium2library python38Packages.robotframework-seleniumlibrary python39Packages.robotframework-selenium2library python39Packages.robotframework-seleniumlibrary

5 packages built:
geckodriver python38Packages.selenium python38Packages.splinter python39Packages.selenium python39Packages.splinter
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
