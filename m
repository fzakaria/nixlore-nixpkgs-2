From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhall-json: fix to work with newer tasty
Date: Fri, 08 Jan 2021 13:12:39 +0000
Message-ID: <108765.c756748871@nixpkgs.nixlore.dev>
In-Reply-To: <108765@nixpkgs.nixlore.dev>
References: <108765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108765#issuecomment-756748871
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the issue about updating to tasty-1.4 in stackage: https://github.com/commercialhaskell/stackage/issues/5795

Looks like a lot of packages haven't updated yet :-\

-----------------------------

Hmm, I don't really understand what is going on here, since `dhall-json` appears to be in the list of packages that haven't updated yet.  However, I don't understand how `dhall-json` could even be in `stackage` if it has a dependency that is not in stackage: `tasty-silver`.

@cideM Do you know what is going on here?
