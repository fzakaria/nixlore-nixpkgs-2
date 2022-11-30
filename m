From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdpUnstable: 2.8.1 -> 2.9.0
Date: Wed, 30 Nov 2022 21:50:43 +0000
Message-ID: <201720.c1332777066@nixpkgs.nixlore.dev>
In-Reply-To: <201720@nixpkgs.nixlore.dev>
References: <201720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201720#issuecomment-1332777066
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This part from the release notes seems relevant:

  > Backported https://github.com/FreeRDP/FreeRDP/pull/8324: Internal replacements for md4, md5 and hmac-md5
For the time being the RDP protocol requires these outdated hash
algorithms. So any distribution that wants to ship a working
FreeRDP should check the options WITH_INTERNAL_MD4 (and depending
on OpenSSL deprecation status WITH_INTERNAL_MD5)
