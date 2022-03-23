From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20211018 -> 20220223
Date: Wed, 23 Mar 2022 04:06:24 +0000
Message-ID: <165216.c1075893234@nixpkgs.nixlore.dev>
In-Reply-To: <165216@nixpkgs.nixlore.dev>
References: <165216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165216#issuecomment-1075893234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Random guess: It has something to do with the custom install file https://github.com/jnsh/arc-theme/blob/master/meson/install-file.py#L36-L40 because it only fails when using remote builder, not when adding ``--builders ""``.
