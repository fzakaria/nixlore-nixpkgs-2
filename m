From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rm .github/workflows/pending-*
Date: Fri, 27 Nov 2020 23:14:30 +0000
Message-ID: <100269.c735008971@nixpkgs.nixlore.dev>
In-Reply-To: <100269@nixpkgs.nixlore.dev>
References: <100269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100269#issuecomment-735008971
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, seems I forgot about this PR.
____
> Maybe the editorconfig check should first be announced on the mailing list ... I'm pretty sure this has been said several times.

Thought I'd already commented on this in another PR but if I did I can't find it.

As this is the fourth attempt at this check I was waiting until we didn't need the weird workarounds.
___
> I'd like to suggest that it'll be more strict, also regarding spaces vs tabs

Disallowing tabs was done in https://github.com/NixOS/nixpkgs/pull/101530. Indentation size is more disruptive, I'm still looking at ways to enable it.

> Also 👍 on whoever that decided it should notify users when this check fails.

Github, currently we aren't able to configure notifications. (IIRC users can disable them globally in their profile?)
