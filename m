From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beeper: 3.71.16 -> 3.80.17
Date: Thu, 12 Oct 2023 18:42:51 +0000
Message-ID: <259636.c1760187516@nixpkgs.nixlore.dev>
In-Reply-To: <259636@nixpkgs.nixlore.dev>
References: <259636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259636#issuecomment-1760187516
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that would be possible for a few different reasons, but mainly it comes down to not having an easy mapping from version to download URL. The update script can (a) only get the URL for the latest version and (b) requires network access to do it, which wouldn't be available during the build. And you would also need to know and provide the hash of the different version you're using.

Anyway, I don't think it will be needed going forward. We should be able to keep the version in Nixpkgs up-to-date without pain now. I think @r-ryantm will be able to open PRs for it automatically based on using Repology and the update script, but if not, it will still be pretty easy for us to create them ourselves.
