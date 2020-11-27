From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskell-updates] fix hercules-ci-agent (after hackage2nix update to agent 0.7.5)
Date: Fri, 27 Nov 2020 16:26:53 +0000
Message-ID: <105140.c734908472@nixpkgs.nixlore.dev>
In-Reply-To: <105140@nixpkgs.nixlore.dev>
References: <105140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105140#issuecomment-734908472
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @roberth,

1. thanks for the PR.
2. thanks for your words. I am sorry for the troubles you had and appreciate the feedback.
3. I think, at least I actually prefer when PRs run hackage2nix (optimally only commiting changes to relevant packages) so that the PR can be tested and understood. There might haven been different policies/reasons in the past (I am not sure), but I talked with @peti about this and they don‘t apply anymore, as far as I understood.

4. I have minor nitpicking with this PR (i.e. a link to the upstream issue about the swagger tests https://github.com/haskell-servant/servant-swagger/issues/129 would be nice, also I don‘t think the overrides belong into the ghc-version specific file.) But to get this into the merge this evening I will merge this how it is and follow-up on the haskell-updates branches directly.
