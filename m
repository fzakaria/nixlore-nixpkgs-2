From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] home-assistant: 2022.2.9 -> 2022.3.1
Date: Fri, 04 Mar 2022 15:22:02 +0000
Message-ID: <162529.c1059257446@nixpkgs.nixlore.dev>
In-Reply-To: <162529@nixpkgs.nixlore.dev>
References: <162529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162529#issuecomment-1059257446
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that `holidays-0.13` makes some tests of `aiopvpc` [fail](https://github.com/azogue/aiopvpc/issues/44).

```text
  disabledTests = [
    # Failures seem related to changes in holidays-0.13, https://github.com/azogue/aiopvpc/issues/44
    "test_number_of_national_holidays"
  ];
```
