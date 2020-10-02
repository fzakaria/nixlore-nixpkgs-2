From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.19.3 -> 1.20.1
Date: Fri, 02 Oct 2020 22:59:17 +0000
Message-ID: <98476.c702991965@nixpkgs.nixlore.dev>
In-Reply-To: <98476@nixpkgs.nixlore.dev>
References: <98476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98476#issuecomment-702991965
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dali99 What do you mean by “crashing the user directory”? I can't find this in the issue you linked.

As for the part about synapse spamming logs… my synapse instance, on which we are fewer than 5 users, logged ~375k log lines yesterday using more or less the nixos-default configuration, without this bug happening (tested by grepping for `InvalidTextRepresentation`). Would this bug make the behavior significantly worse? Having tracebacks in the logs is something I remember synapse regularly doing (though I guess it happens less nowadays), so unless it'd increase by an order of magnitude I'm not sure it's (by itself and not counting that “crashing the user directory” issue) worth risking backwards-compatibility breakage so close to 20.03 EOL?

Also anyway, thank you for the report, regardless of the end result it's great you reported this!
