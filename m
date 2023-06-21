From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Wed, 21 Jun 2023 06:26:56 +0000
Message-ID: <238331.c1600255862@nixpkgs.nixlore.dev>
In-Reply-To: <238331@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#issuecomment-1600255862
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you're still relying

Makes sense, so removing the functions is the right goal.
What remains is dealing with the breaking change better, so to make this PR step 1 of the migration, you could turn the placeholders back into working implementations.
