From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teos: 0.1.2 -> 0.2.0
Date: Wed, 08 Feb 2023 23:15:53 +0000
Message-ID: <215182.c1423363595@nixpkgs.nixlore.dev>
In-Reply-To: <215182@nixpkgs.nixlore.dev>
References: <215182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215182#issuecomment-1423363595
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-darwin I see failure on

```
retrier::tests::test_retry_tower_rejected
retrier::tests::test_retry_tower_subscription_error
```

----

x86_64-darwin works just fine
