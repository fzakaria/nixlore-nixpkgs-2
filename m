From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector: 0.31.0 -> 0.33.0
Date: Tue, 24 Aug 2021 05:26:34 +0000
Message-ID: <135243.c904333333@nixpkgs.nixlore.dev>
In-Reply-To: <135243@nixpkgs.nixlore.dev>
References: <135243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135243#issuecomment-904333333
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think any change is hard to test on hardware you don't own, but we shouldn't merge in changes that break a system just because of that, and ofborg is there to catch unintentional breakages.

One can test changes on hardware they don't have access to using vms. A cursory search for macos vms shows up https://github.com/myspaghetti/macos-virtualbox for example. Can't vouch whether it's any good or not, I do have a darwin machine, so I have only needed to set up linux vms.
