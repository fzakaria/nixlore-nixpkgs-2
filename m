From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Fri, 07 Oct 2022 01:45:34 +0000
Message-ID: <194310.c1271000460@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1271000460
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we vendor those downloads instead of using ours?

Other than the potential for TLS fingerprints to become wrong with e.g. nixpkgs BoringSSL, I will also note that curl-impersonate's patch is designed to apply to a specific version of curl, and that e.g. https://github.com/lwthiker/curl-impersonate/blob/f36059324c05b30d137ad7a961d69114e5489534/chrome/patches/curl-impersonate.patch right now cannot be applied to `curl-7_85_0`. We wouldn't want to hold back curl for the far fewer curl-impersonate users.
