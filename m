From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 10081 packages disapeared from packages.json
Date: Thu, 18 Feb 2021 15:01:48 +0000
Message-ID: <110348.c781404792@nixpkgs.nixlore.dev>
In-Reply-To: <110348@nixpkgs.nixlore.dev>
References: <110348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110348#issuecomment-781404792
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might also be a redefinition of a "project" on the repology side, i.e. duplicates that weren't detected before. Projects != Packages.

Do we know the revisions of before and after? We could check whether anything went missing from packages.json in the tarball because that's the source of Repology's data.
