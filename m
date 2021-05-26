From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 7.76.1 -> 7.77.0
Date: Wed, 26 May 2021 14:42:06 +0000
Message-ID: <124502.c848828073@nixpkgs.nixlore.dev>
In-Reply-To: <124502@nixpkgs.nixlore.dev>
References: <124502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124502#issuecomment-848828073
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably backport this one to 20.09:

- https://curl.se/docs/CVE-2021-22901.html
  https://github.com/curl/curl/commit/7f4a9a9b2a49547eae24d2e19bc5c346e9026479

These two I feel are optional:
- https://curl.se/docs/CVE-2021-22897.html
  https://github.com/curl/curl/commit/bbb71507b7bab52002f9b1e0880bed6a32834511
- https://curl.se/docs/CVE-2021-22898.html
  https://github.com/curl/curl/commit/39ce47f219b09c380b81f89fe54ac586c8db6bde
