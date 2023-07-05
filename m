From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.libusermetrics: init at 1.3.0
Date: Wed, 05 Jul 2023 12:44:20 +0000
Message-ID: <241335.c1621684987@nixpkgs.nixlore.dev>
In-Reply-To: <241335@nixpkgs.nixlore.dev>
References: <241335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241335#issuecomment-1621684987
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tst_QmlTests` test always takes pretty much exactly 3 minutes to complete. Not sure if this is something intentional or some timeout, I'd like to look into this more:
```
Running tests...
Test project /build/source/build
    Start 1: usermetricsinput-integration-tests
    Start 2: usermetricsoutput-integration-tests
    Start 3: usermetricsinput-unit-tests
    Start 4: usermetricsoutput-unit-tests
    Start 5: usermetricsservice-unit-tests
    Start 6: tst_QmlTests
1/6 Test #1: usermetricsinput-integration-tests ....   Passed    0.04 sec
2/6 Test #2: usermetricsoutput-integration-tests ...   Passed    0.05 sec
3/6 Test #4: usermetricsoutput-unit-tests ..........   Passed    0.33 sec
4/6 Test #3: usermetricsinput-unit-tests ...........   Passed    0.37 sec
5/6 Test #5: usermetricsservice-unit-tests .........   Passed    0.59 sec
6/6 Test #6: tst_QmlTests ..........................   Passed  180.28 sec
```
