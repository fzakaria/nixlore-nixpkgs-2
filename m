From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumblebee-status: init at 2.2.0
Date: Wed, 13 Sep 2023 07:45:58 +0000
Message-ID: <254772.c1717116876@nixpkgs.nixlore.dev>
In-Reply-To: <254772@nixpkgs.nixlore.dev>
References: <254772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254772#issuecomment-1717116876
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I don't understand is why you chose to have a list of plugins

@lorenzleutgeb It used to be an attribute set, but I need the `name` for the warning messages... which are currently unused right now. Will think about this some more.
