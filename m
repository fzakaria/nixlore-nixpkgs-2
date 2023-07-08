From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.canals: init at 0.2.2
Date: Sat, 08 Jul 2023 08:16:48 +0000
Message-ID: <242175.r1520669608@nixpkgs.nixlore.dev>
In-Reply-To: <242175@nixpkgs.nixlore.dev>
References: <242175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242175#pullrequestreview-1520669608
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we run the tests? Adding the following works on my aarch64-darwin machine:

```
  nativeCheckInputs = [
    pytestCheckHook
  ] ++ passthru.optional-dependencies.mermaid;
```
(also need to add `rec` if taking this approach)
