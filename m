From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pipewire 0.3.31
Date: Fri, 02 Jul 2021 20:29:55 +0000
Message-ID: <128540.c873242092@nixpkgs.nixlore.dev>
In-Reply-To: <128540@nixpkgs.nixlore.dev>
References: <128540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128540#issuecomment-873242092
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would be nice to have a couple of people test this PR and report their results here.

I've been using it for a few days now fwiw, all seems normal.

> But more importantly the module needs some way to add to the device db without replicating the whole db in user config.

I don't know if this should block the PR though? The device DB isn't new, and was introduced a number of releases / months ago afaik. Given that we haven't been writing the default device list to /etc at all, I'm assuming the db has been effectively empty this whole time?

Larger changes to the nixos module seem like something that can be delegated to another dedicated PR, and I can remove the relevant commit if that makes it easier. I only included it because the updater script said to, but fixing it in such a way that it can be merged with user config is tbh a major change to the entire module design.
