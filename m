From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-table-extra: 5.0.2 -> 5.0.3
Date: Sun, 11 Apr 2021 19:12:06 +0000
Message-ID: <117313.c817357471@nixpkgs.nixlore.dev>
In-Reply-To: <117313@nixpkgs.nixlore.dev>
References: <117313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117313#issuecomment-817357471
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's kinda strange how https://github.com/NixOS/nixpkgs/pull/117313 seems to take this version into account, I guess the version diff is computed from  your local checkout which was containing this commit already. I think we should close this and regenerate https://github.com/NixOS/nixpkgs/pull/117316 for 5.0.2 -> 5.0.4 for the sake of limiting the number of commits. (or take it into account in the future) else I can merge both consecutively.
