From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't set phases
Date: Tue, 16 Aug 2022 07:44:23 +0000
Message-ID: <186899.r1073642325@nixpkgs.nixlore.dev>
In-Reply-To: <186899@nixpkgs.nixlore.dev>
References: <186899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186899#pullrequestreview-1073642325
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think we should be renaming phases. It's been this for a very long time and may break code elsewhere.

Setting phases is generally discouraged but there can be good reasons. Typically it will be set by generic builders only, as you can see in this PR.
