From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: yaws-2.0.6: 3 advisories [9.8]
Date: Tue, 06 Oct 2020 23:33:35 +0000
Message-ID: <99871.c704607225@nixpkgs.nixlore.dev>
In-Reply-To: <99871@nixpkgs.nixlore.dev>
References: <99871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99871#issuecomment-704607225
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2020-12872 seems to be fixed with recent OpenSSL version:  https://github.com/erlyaws/yaws/issues/402

On 20.03 we are still building ErlangR18 with OpenSSL 1.0.2u (which is marked as insecure there). Also the CVE description says everything below OTP 21 is vulnerable. One of the maintainers should probably chip in here.
