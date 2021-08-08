From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] k3s: token file
Date: Sun, 08 Aug 2021 08:38:04 +0000
Message-ID: <130269.r724877438@nixpkgs.nixlore.dev>
In-Reply-To: <130269@nixpkgs.nixlore.dev>
References: <130269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130269#pullrequestreview-724877438
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for missing this for a bit, whoops.

The change is backwards compatible (new option with a default), so it seems fine to backport it.. and arguably it's a minor security update in that it calls out a security risk of using 'token'.

I think it's worth merging because of the above.

Reviewed-by: euank <euank@users.noreply.github.com>
