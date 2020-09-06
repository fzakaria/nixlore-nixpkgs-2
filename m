From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.3.4 -> 0.3.5
Date: Sun, 06 Sep 2020 04:47:28 +0000
Message-ID: <96967.c687700108@nixpkgs.nixlore.dev>
In-Reply-To: <96967@nixpkgs.nixlore.dev>
References: <96967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96967#issuecomment-687700108
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
warning: unknown setting 'experimental-features'
error: --- Error --- nix-daemon
builder for '/nix/store/07lwkniizmn41bc6l45lp00d1lvh7cxb-pdfcpu-0.3.5.drv' failed with exit code 1; last 10 log lines:
  Building subPackage ./pkg/filter
  Building subPackage ./pkg/font
  Building subPackage ./pkg/log
  Building subPackage ./pkg/pdfcpu
  Building subPackage ./pkg/pdfcpu/validate
  Building subPackage ./pkg/types
  running tests
  Failed access to font dir: mkdir /homeless-shelter: permission denied
  FAIL      github.com/pdfcpu/pdfcpu/pkg/api        0.001s
  FAIL
```
