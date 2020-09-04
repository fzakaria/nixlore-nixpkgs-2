From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Fri, 04 Sep 2020 18:43:38 +0000
Message-ID: <96830.r482874388@nixpkgs.nixlore.dev>
In-Reply-To: <96830@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#pullrequestreview-482874388
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While a little refactoring on the prometheus exporters side wouldn't be amiss (in order to allow the warnings to apply to prometheus-exporter use, not just standalone use of the poller), I think blocking this addition on said refactoring wouldn't make much sense.

I'm happy with how the other points have been addressed, so I'd be all for merging it — @aanderse is that alright with you?

Reviewed-by: lheckemann <lheckemann@users.noreply.github.com>
