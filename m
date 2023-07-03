From: "JakeStanger" <JakeStanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: init at 0.13.0
Date: Mon, 03 Jul 2023 15:14:00 +0000
Message-ID: <241277.c1618599335@nixpkgs.nixlore.dev>
In-Reply-To: <241277@nixpkgs.nixlore.dev>
References: <241277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241277#issuecomment-1618599335
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, Ironbar author here, happy to see it get some love and excited to see it get packaged :)

I'll keep development discussion over in the repo, but just wanted to clarify:

> Seems like it is based on client/server module but the server seems to die pretty fast , i cant ping it.

There is a small IPC server that allows for clients to perform some external interactions, but it's otherwise unrequited. It's behind a feature flag so can be turned off if desired.

> Currently ironbar doesn't start without a default config

This is correct. It should be sufficient to stick an empty object `{}`  in `~/config/ironbar/config.json` for now. A more complete working example can also be found in the repo.

Everything should work nicely on NixOS already, since I've had a couple of people help out and package it for Flake/Home-Manager and add a couple of fixes in.

Give me a shout if you need anything, happy to help out here.
