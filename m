From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr-68: drop
Date: Thu, 10 Sep 2020 13:38:31 +0000
Message-ID: <97612.c690295037@nixpkgs.nixlore.dev>
In-Reply-To: <97612@nixpkgs.nixlore.dev>
References: <97612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97612#issuecomment-690295037
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why was 52 kept around? Also, this is the only use of `nss_3_44` in nixpkgs. That's an ESR release though and we might need it for Firefox 78 if that becomes incompatible with newer nss releases.
