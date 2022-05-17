From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5Packages.kimageformats: enable HEIF/HEIC
Date: Tue, 17 May 2022 11:43:17 +0000
Message-ID: <172847.c1128766113@nixpkgs.nixlore.dev>
In-Reply-To: <172847@nixpkgs.nixlore.dev>
References: <172847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172847#issuecomment-1128766113
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now. On stable though. If you build `plasma5Packages.kimageformats` with and without this PR you'll see that with it there is `lib/qt-5.15.3/plugins/imageformats/kimg_heif.so` and without it, there isn't.
