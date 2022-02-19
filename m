From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/syncoid: enable N:N dataset mappings
Date: Sat, 19 Feb 2022 20:37:38 +0000
Message-ID: <147559.r887964206@nixpkgs.nixlore.dev>
In-Reply-To: <147559@nixpkgs.nixlore.dev>
References: <147559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559#pullrequestreview-887964206
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for ignoring this PR, but I have started to feel like I can't keep up with the changes to this module.

Perhaps this is explained in some previous discussion, but what do you mean by N:N dataset mappings? Could you provide an example config, and perhaps add it to the NixOS test?

I also am concerned about how DynamicUser interacts with delegated permissions. What happens if the power fails or the machine crashes in the middle of running syncoid? Wouldn't that cause the permissions to never be removed, and potentially later given to another DynamicUser service that reuses the same UID?
