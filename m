From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2.6.5 -> 2.7.0
Date: Thu, 27 May 2021 10:03:59 +0000
Message-ID: <124505.c849506251@nixpkgs.nixlore.dev>
In-Reply-To: <124505@nixpkgs.nixlore.dev>
References: <124505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124505#issuecomment-849506251
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm Added your fix and warning about mismatching postgres versions. I don't think we can really dictate which version is used, since the user may already have a postgres instance for something else which could then break or have older discourse backups which would likely require an older postgres version for restoration. The alternative I can see is making it an assertion and adding an option to override the assertion.
