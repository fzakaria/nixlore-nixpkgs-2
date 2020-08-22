From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: fix build for darwin
Date: Sat, 22 Aug 2020 17:33:03 +0000
Message-ID: <95826.c678669185@nixpkgs.nixlore.dev>
In-Reply-To: <95826@nixpkgs.nixlore.dev>
References: <95826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95826#issuecomment-678669185
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel That would require this change to be backported to "release-20.03" branch first. If you can, please open another PR against that branch, will need to test it again. The commit will need to be cherry-picked with "-x" option, as documented in https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches .
