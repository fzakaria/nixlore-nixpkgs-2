From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use stdenvNoCC when not building
Date: Wed, 24 Mar 2021 12:32:15 +0000
Message-ID: <117451.c805782952@nixpkgs.nixlore.dev>
In-Reply-To: <117451@nixpkgs.nixlore.dev>
References: <117451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117451#issuecomment-805782952
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Naming discussion would be good in a separate issue, but I don't know if smallenv is any more descriptive than stdenvNoCC.

Would this PR introduce unexpected breakage? I haven't been able to test it because of the number of rebuilds.
