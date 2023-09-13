From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php: add new Composer builder
Date: Wed, 13 Sep 2023 10:34:13 +0000
Message-ID: <248184.c1717374052@nixpkgs.nixlore.dev>
In-Reply-To: <248184@nixpkgs.nixlore.dev>
References: <248184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184#issuecomment-1717374052
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius Speaking as the creator (not leader, we're not organized really) of the @NixOS/php team we used to have the team as the codeowners and people were fine with that. However, we diverged from that back in #126191.

This is because no teams have write access to the repository because they want to manage that per individual rather than teams. So teams doesn't work in the CODEOWNERS file. This is nowadays mentioned here: https://github.com/NixOS/nixpkgs/blob/master/.github/CODEOWNERS#L10-L12 -- it wasn't mentioned back then and we did the change to make the pings work and to avoid warnings.

So by bringing this piece of history I'll get to what I actually want to say :joy: 

The PHP team have since it was created have had a standard that the team owns all the files, both as codeowners and marked as maintainers. This is of course something that can be changed in the future. However, this isn't the PR to discuss or do that change.

So I find it fully reasonable to allow that change of CODEOWNERS in this PR since it's partly a rename but also introduction of new files that is critical to this new and cool builder.

Also as @drupol has said: People have had a long time to speak up. If they want to be removed, they have had a long time to say so. It's also not hard to file a new PR to remove yourself later if you have very strong objections.

So I'm very fine with this. If @drupol is happy with the current state and it all builds. I'm fine and I'll be happy to merge it :slightly_smiling_face:
