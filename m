From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nixos/acme regression: chown: Operation not permitted
Date: Thu, 11 Mar 2021 19:01:00 +0000
Message-ID: <115976.c796968960@nixpkgs.nixlore.dev>
In-Reply-To: <115976@nixpkgs.nixlore.dev>
References: <115976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115976#issuecomment-796968960
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1f054921b5cd7b09cd1c2dd29283b67e5eaddf8a seems to have removed a log message that I would have found helpful here:

> Please fix the permissions under ${data.webroot}/.well-known/acme-challenge

That changes the error from a "this module is broken" to "this module is guiding me to do a manual data migration". That's a big deal.

Luckily 1f054921b5cd7b09cd1c2dd29283b67e5eaddf8a did add `set -x`, which was very helpful.
