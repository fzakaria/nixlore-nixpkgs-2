From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gupnp-igd build flaky
Date: Wed, 28 Apr 2021 16:16:28 +0000
Message-ID: <119288.c828586850@nixpkgs.nixlore.dev>
In-Reply-To: <119288@nixpkgs.nixlore.dev>
References: <119288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119288#issuecomment-828586850
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If (for example) the test takes 25-35 seconds, and the timeout is 30 seconds, increasing the timeout to 300 seconds would be a perfectly reasonable long-term fix IMO.  Why wouldn't it be?  TImeouts are there to catch things that have got stuck, not to test that something is fast, so they don't need to be anywhere close to how long something actually takes, as long as they're short enough that they'll catch stuck processes promptly.
