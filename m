From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nb: init at 5.7.8
Date: Tue, 17 May 2022 18:35:59 +0000
Message-ID: <110962.c1129193835@nixpkgs.nixlore.dev>
In-Reply-To: <110962@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962#issuecomment-1129193835
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's an option but also a moving target. I was hoping we could find a way to wrap it such that that's not necessary. I think we could simply embed the `PATH` that ends up in the wrapper at the top of the script instead. But the problem remains that wrapping means explicitly specifying dependencies and that means we need to figure out all of the dependencies, which aren't actually documented and are not all obvious at first glance when reading/searching the script.
