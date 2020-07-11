From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: add "fetchConfigured" for fetching only things required for the build
Date: Sat, 11 Jul 2020 13:19:38 +0000
Message-ID: <92302.c657061239@nixpkgs.nixlore.dev>
In-Reply-To: <92302@nixpkgs.nixlore.dev>
References: <92302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92302#issuecomment-657061239
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to make it the default, but I decided I didn't want to update the fetch hashes of everything in one go (e.g. Tensorflow's hash changes, and possibly some other things too)
