From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move "unstable" from version to pname
Date: Fri, 22 Jan 2021 08:19:42 +0000
Message-ID: <110442.c765226656@nixpkgs.nixlore.dev>
In-Reply-To: <110442@nixpkgs.nixlore.dev>
References: <110442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110442#issuecomment-765226656
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a revision is used instead of a reference or explicit release, it not always means it corresponds to an unstable version. The `unstable'` addition to the name is to indicate the unstable variant, as @jonringer points out, to differentiate from the stable version. Sometimes, we need to fetch a revision because using patches is not workable. Changing the `pname` affects `nix-env` users.
