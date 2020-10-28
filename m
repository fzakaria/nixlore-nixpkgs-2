From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.10 -> 0.3.12
Date: Wed, 28 Oct 2020 09:03:04 +0000
Message-ID: <101715.c717795458@nixpkgs.nixlore.dev>
In-Reply-To: <101715@nixpkgs.nixlore.dev>
References: <101715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101715#issuecomment-717795458
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see why it worked for me. @FRidh already removed the half-applied patch (4e29151910288bf478248d793f77d18226bf3f6d) so this change was then only toucing the version string for me. I just pushed a revert of my merge of this PR. I think we need to do this once more properly...
