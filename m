From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 102: imagemagick-6.9.12-12: 45 advisories [9.8]
Date: Thu, 17 Jun 2021 17:55:56 +0000
Message-ID: <124642.c863443263@nixpkgs.nixlore.dev>
In-Reply-To: <124642@nixpkgs.nixlore.dev>
References: <124642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124642#issuecomment-863443263
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I ticked your findings and took a look on the remaining two.

| CVE |  |
|--------|------------|
| CVE-2021-20311 | Backport is https://github.com/ImageMagick/ImageMagick6/commit/e53e24b078f7fa586f9cc910491b8910f5bdad2e , found it when I cherry-picked the original fix to IM6 and ended up with an empty commit. |
| CVE-2021-20244 | Seems to actually lack a backport. I created a PR here https://github.com/ImageMagick/ImageMagick6/pull/158: As the threat seems to be rather minor to me, I'd rather wait for the PR to be merged and released than to patch Nixpkgs. |
