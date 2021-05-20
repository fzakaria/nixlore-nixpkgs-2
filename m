From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.envoy-reader: init at 0.19.0
Date: Thu, 20 May 2021 12:13:54 +0000
Message-ID: <123727.c845045823@nixpkgs.nixlore.dev>
In-Reply-To: <123727@nixpkgs.nixlore.dev>
References: <123727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123727#issuecomment-845045823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems unrelated to this change, but I guess `ffmpeg` should be in `checkInputs` unless we wanna patch https://github.com/home-assistant/core/blob/922eec09098e0462b64bea91210a674512b8530a/homeassistant/components/ffmpeg/__init__.py#L42. That would increase the closure size though.
