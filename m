From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapBintoolsWith: support LINK.EXE-style args in purity checks
Date: Sat, 29 Apr 2023 14:29:39 +0000
Message-ID: <228820.r1406989460@nixpkgs.nixlore.dev>
In-Reply-To: <228820@nixpkgs.nixlore.dev>
References: <228820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228820#pullrequestreview-1406989460
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, we could add other exceptions such as https://learn.microsoft.com/en-us/cpp/build/reference/ilk-name-incremental-database-file?view=msvc-170 / https://learn.microsoft.com/en-us/cpp/build/reference/linkrepro?view=msvc-170 if we wanted to have more fine-grained rejections.

But I don't know whether it's worth it.

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
