From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Wed, 13 Apr 2022 13:59:08 +0000
Message-ID: <162538.c1098086443@nixpkgs.nixlore.dev>
In-Reply-To: <162538@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#issuecomment-1098086443
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt The updated `python3Packages.levenshtein` version fails to build, and that shows on the hydra jobs for it... why was it included in the merge?

EDIT: Looks like even with that one reverted, `puddletag` fails to build due having an exact version req on `lxml==4.7.1`, hahh.
