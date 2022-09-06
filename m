From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcp: init at 0.4.0
Date: Tue, 06 Sep 2022 12:32:55 +0000
Message-ID: <152869.c1238088284@nixpkgs.nixlore.dev>
In-Reply-To: <152869@nixpkgs.nixlore.dev>
References: <152869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152869#issuecomment-1238088284
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail on my system
```
=== RUN   TestTimeCriticalProtocol_Bootstrap_connectsBootstrapPeersInParallel
    protocol_test.go:127: 
                Error Trace:    protocol_test.go:127
                Error:          Max difference between 50ms and 76.904548ms allowed is 2.5e+07, but difference was -2.6904548e+07
                Test:           TestTimeCriticalProtocol_Bootstrap_connectsBootstrapPeersInParallel
--- FAIL: TestTimeCriticalProtocol_Bootstrap_connectsBootstrapPeersInParallel (0.17s)
=== RUN   TestProtocol_Bootstrap_errorOnNoConfiguredBootstrapPeers
--- PASS: TestProtocol_Bootstrap_errorOnNoConfiguredBootstrapPeers (0.00s)
=== RUN   TestProtocol_Bootstrap_cantConnectToOneLessThanThreshold
--- PASS: TestProtocol_Bootstrap_cantConnectToOneLessThanThreshold (0.00s)
=== RUN   TestProtocol_Bootstrap_cantConnectToMultipleLessThanThreshold
--- PASS: TestProtocol_Bootstrap_cantConnectToMultipleLessThanThreshold (0.00s)
=== RUN   TestProtocol_Bootstrap_cantConnectButGreaterThanThreshold
--- PASS: TestProtocol_Bootstrap_cantConnectButGreaterThanThreshold (0.00s)
=== RUN   TestProtocol_DiscoveryIdentifier_returnsCorrect
--- PASS: TestProtocol_DiscoveryIdentifier_returnsCorrect (0.00s)
FAIL
FAIL    github.com/dennis-tra/pcp/pkg/dht       0.634s
FAIL
```
