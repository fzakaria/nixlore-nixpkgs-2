From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: B5.0.1 -> B6-rc1
Date: Fri, 28 Oct 2022 17:44:48 +0000
Message-ID: <192430.r1160419684@nixpkgs.nixlore.dev>
In-Reply-To: <192430@nixpkgs.nixlore.dev>
References: <192430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192430#pullrequestreview-1160419684
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That's a "Beta 6 Release Candidate" version and therefore shouldn't be the default version in Nixpkgs.

You could offer it as an alternative attribute a la `zfs_unstable` but we should respect upstream's decision on whether their software should be shipped or not.
