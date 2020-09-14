From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ufraw: libexiv2.so: undefined reference
Date: Mon, 14 Sep 2020 07:15:39 +0000
Message-ID: <97946.c691867263@nixpkgs.nixlore.dev>
In-Reply-To: <97946@nixpkgs.nixlore.dev>
References: <97946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97946#issuecomment-691867263
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C++ linking issues are not really my expertise. I guess we can mark the package as broken to be eventually removed since it is unmaintained upstream. Bringing back the old exiv2 would be too much work since we would have to backport lot of CVE patches.
