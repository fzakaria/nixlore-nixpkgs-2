From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for RFC108 imperative containers
Date: Mon, 23 Mar 2026 17:21:35 +0000
Message-ID: <216025.c4112327798@nixpkgs.nixlore.dev>
In-Reply-To: <216025@nixpkgs.nixlore.dev>
References: <216025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216025#issuecomment-4112327798
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's acceptable to add so much nspawn related logic hardcoded into switch-to-configuration. I'm struggling to see the use-case we're trying to solve here, since it doesn't look like any of the `X-ActivationStrategy` stuff is used. If the containers are imperative, shouldn't there be no interaction needed with switch-to-configuration at all?
