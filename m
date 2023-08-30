From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odig: Init at 0.0.9
Date: Wed, 30 Aug 2023 11:24:48 +0000
Message-ID: <241493.c1698977311@nixpkgs.nixlore.dev>
In-Reply-To: <241493@nixpkgs.nixlore.dev>
References: <241493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241493#issuecomment-1698977311
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the `build*Package` names are what is bothering you, should we think about renaming them to `mk*Package`? If we decide to do so, then perhaps `mkTopkgPackage` would be a better name? (and eventually buildDunePackage etc. would be deprecated in favour of mkDunePackage). (Although don't feel too strongly about this myself).

Regarding the usefulness of this new utility, what are some other derivations that could benefit from this? If we don't have any other derivations right now, then perhaps we can hold off introducing it until there is a need.
