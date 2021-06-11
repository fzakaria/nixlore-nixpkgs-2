From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Firefox_shows_public_certificate_authorities_as_=E2=80=9Cno?= =?utf-8?q?t_recognized_by_Mozilla=E2=80=9D?=
Date: Fri, 11 Jun 2021 18:48:24 +0000
Message-ID: <126065.c859774105@nixpkgs.nixlore.dev>
In-Reply-To: <126065@nixpkgs.nixlore.dev>
References: <126065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126065#issuecomment-859774105
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So at least the emergency fix is in `nixos-21.05` now, and seems to work — there is no scary warning about unrecognized certificate issuer, and addon installation and updating seems to work (I did not immediately notice this part of the problem, because I was using an existing profile with the needed addons already installed). Did not test the `extraPolicies.ExtensionSettings` part yet, but I guess that the addon installation would work too.

Should I just close this issue now (because the Firefox part has been handled), or would you prefer to keep it open, even though the problem in the form described at the first message does not exist anymore?

Also I just found #8247, where this change should probably be noted too.
