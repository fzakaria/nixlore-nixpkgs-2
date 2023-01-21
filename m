From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add service to propagate status of activationScripts
Date: Sat, 21 Jan 2023 18:01:10 +0000
Message-ID: <208942.c1399300747@nixpkgs.nixlore.dev>
In-Reply-To: <208942@nixpkgs.nixlore.dev>
References: <208942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208942#issuecomment-1399300747
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this feels hacky to me. Could we make this more straight forward?

I'm open to ideas.

I guess when we at some point(?) get systemd in stage-1, we'd implement activationScripts as a systemd service and this won't be needed anymore?

But until then, I really think we should have a way to tell systemd about activationScripts failures, like this PR.
