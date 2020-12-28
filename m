From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] KDE Applications: 20.12.0, KDE Frameworks: 5.77, dependencies, patches
Date: Mon, 28 Dec 2020 11:16:27 +0000
Message-ID: <107666.c751678367@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666#issuecomment-751678367
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This branch also includes the fix for fetch-kde-qt.sh from #104684. (But this could be omitted, fit the "new" approach of downloading and hashing the archives is deemed more suitable)

What are the advantages of extracting the file hashes from HTML instead of hashing the downloaded files? I want to be sure the additional complexity is justified.
