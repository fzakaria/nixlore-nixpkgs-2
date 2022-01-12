From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamrt copy of libcurl-gnutls.so.4 segfaults when used in steam fhs-env
Date: Wed, 12 Jan 2022 10:32:53 +0000
Message-ID: <154479.c1010895337@nixpkgs.nixlore.dev>
In-Reply-To: <154479@nixpkgs.nixlore.dev>
References: <154479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154479#issuecomment-1010895337
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait for https://nixpk.gs/pr-tracker.html?pr=145610 to proceed with this issue. It looks like the steam copy of `libcurl-gnutls.so.4` includes features like RTMP support that are currently not possible to replicate without that PR in nixpkgs.
