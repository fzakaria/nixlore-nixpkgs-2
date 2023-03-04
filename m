From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: always use profile_path() for system closure paths
Date: Sat, 04 Mar 2023 11:19:22 +0000
Message-ID: <209829.r1324998538@nixpkgs.nixlore.dev>
In-Reply-To: <209829@nixpkgs.nixlore.dev>
References: <209829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209829#pullrequestreview-1324998538
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Apologies for the delay in the review, I wanted to do this when my mental load was low. :)
This seems a clear improvement and I do not see why it would produce any regression, at least, it should introduce new bugs, old ones can still lurk into that code.

@nikstur We should check what we do in lzbt regarding this kind of things.

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
