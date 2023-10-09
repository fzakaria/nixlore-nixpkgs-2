From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: avoid LD_LIBRARY_PATH leaks
Date: Mon, 09 Oct 2023 19:09:50 +0000
Message-ID: <257890.r1665127841@nixpkgs.nixlore.dev>
In-Reply-To: <257890@nixpkgs.nixlore.dev>
References: <257890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257890#pullrequestreview-1665127841
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

IntelliJ community and Rider work, LGTM. I did also run into this issue in the past, but I didn't know about `jna.library.path`.

`icu` in LD_LIBRARY_PATH used to be required some major versions of rider/dotnet ago, but not anymore it seems.

Reviewed-by: raphaelr <raphaelr@users.noreply.github.com>
