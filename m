From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gupnp-igd build flaky
Date: Fri, 16 Apr 2021 15:14:52 +0000
Message-ID: <119288.c821247969@nixpkgs.nixlore.dev>
In-Reply-To: <119288@nixpkgs.nixlore.dev>
References: <119288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119288#issuecomment-821247969
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've not run into this, but I don't love flaky tests. Since this passes as long as the system isn't under load... I suppose the best way is to disable the test? Because increasing the timeout doesn't seem like a good long-term fix.
