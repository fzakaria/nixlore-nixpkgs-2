From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stripe-cli: 1.10.3 -> 1.13.12
Date: Tue, 21 Mar 2023 00:48:39 +0000
Message-ID: <222154.r1349575530@nixpkgs.nixlore.dev>
In-Reply-To: <222154@nixpkgs.nixlore.dev>
References: <222154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222154#pullrequestreview-1349575530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

a test wants to connect to the internet 

```
--- FAIL: TestConflictWithPluginCommand (0.00s)
    resources_test.go:29: 
                Error Trace:    /build/source/pkg/cmd/resources_test.go:29
                Error:          Received unexpected error:
                                Get "https://stripe.jfrog.io/artifactory/stripe-cli-plugins-local/plugins.toml": dial tcp: lookup stripe.jfrog.io on [::1]:53: read udp [::1]:46227->[::1]:53: read: connection refused
                Test:           TestConflictWithPluginCommand
stripe version master
stripe version master
stripe version master
FAIL
FAIL    github.com/stripe/stripe-cli/pkg/cmd    0.070s
FAIL
error: builder for '/nix/store/a02rxdpizq5y7r42lxhlpwqg87p89ipa-stripe-cli-1.13.12.drv' failed with exit code 1;
```
