From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zing: init at 24.03.0.0
Date: Thu, 14 Nov 2024 18:21:30 +0000
Message-ID: <256354.c2477120479@nixpkgs.nixlore.dev>
In-Reply-To: <256354@nixpkgs.nixlore.dev>
References: <256354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256354#issuecomment-2477120479
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nice thing is that it’s proprietary so at least nobody will use it in anything intended to be built on Hydra, and it does at least have a reason to exist. Some concerns, though:

* @TerrorJack Are you still interested in actively maintaining this package, in particular to keep up with security updates for all versions in a timely manner?

* Do we really need all the versions? Is anyone going to deploy JDK 8 with this?

* It seems like you need a paid licence to deploy it and that the free download only permits you to “use and evaluate the Product solely for its internal testing and development purposes”. They also want a sign‐up for that download – I am not sure we are adequately signposting that you cannot actually deploy this without paying them them “Request a Quote” money. I am also not sure if they are going to be happy with these deep links as opposed to, say, `requireFile`. This reminds me a bit of the Atlassian packages where we started shipping versions that required truly exorbitant licence fees to legally deploy. This is my main concern.

* The package name should perhaps be something like `azul-platform-prime` if we’re going to include this.
