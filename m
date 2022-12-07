From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: bump
Date: Wed, 07 Dec 2022 16:56:19 +0000
Message-ID: <204853.r1208790624@nixpkgs.nixlore.dev>
In-Reply-To: <204853@nixpkgs.nixlore.dev>
References: <204853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204853#pullrequestreview-1208790624
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

They all seem to use `fetchSubmodules`, the hash mismatch is probably introduced by `fetchgit`

Are you on macos? I'm not sure what other sanitation we can do since `leaveDotGit` is true

anyways, changes lgtm, we can worry about the hash mismatches later

Reviewed-by: figsoda <figsoda@users.noreply.github.com>
