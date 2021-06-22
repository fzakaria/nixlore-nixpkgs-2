From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: convert 21.05 release notes to CommonMark
Date: Tue, 22 Jun 2021 15:28:34 +0000
Message-ID: <127734.c866085697@nixpkgs.nixlore.dev>
In-Reply-To: <127734@nixpkgs.nixlore.dev>
References: <127734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127734#issuecomment-866085697
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR converts the 21.05 release notes to CommonMark to continue work toward [RFC 72](https://github.com/NixOS/rfcs/blob/master/rfcs/0072-commonmark-docs.md).

Since people are still editing the 21.05 release notes when doing backports, we should backport this conversion. Warning: this will mess up existing release note changes people have made but not merged yet. Our only other alternative is to wait until 2022 to convert this section of the manual, which I think is too long to wait.

After this is merged, people will have to follow the [Generating 21.11 release notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes) steps for 21.05 too.
