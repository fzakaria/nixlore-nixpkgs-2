From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Qt5 spring cleaning
Date: Thu, 19 Jan 2023 02:17:14 +0000
Message-ID: <210062.c1396356121@nixpkgs.nixlore.dev>
In-Reply-To: <210062@nixpkgs.nixlore.dev>
References: <210062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210062#issuecomment-1396356121
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> kCFURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0))  API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 11 ), // Mac OS X 10.7.3 and later, include information in the bookmark data which allows the same sandboxed process to access the resource after being relaunched

I seem to have the same errors (with other package though) on GitHub builders when building my NUR packages for binary cache
https://github.com/ilya-fedin/nur-repository/actions/runs/3954209355/jobs/6771316602
