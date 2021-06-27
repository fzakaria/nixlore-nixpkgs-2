From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home Assistant NixOS test fails
Date: Sun, 27 Jun 2021 16:30:32 +0000
Message-ID: <128327.c869190270@nixpkgs.nixlore.dev>
In-Reply-To: <128327@nixpkgs.nixlore.dev>
References: <128327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128327#issuecomment-869190270
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 19581cb9619d58f76e10293b7a57aaf477db28d9, `setuptools` was removed from `python3Packages.jinja2`'s `propagatedBuildInputs`. So the solution is to add it to `home-assistant`'s because it is used in https://github.com/home-assistant/core/blob/2021.6.6/homeassistant/util/package.py#L13.
