From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ppp: 2.4.9 -> 2.5.0
Date: Tue, 25 Apr 2023 13:54:33 +0000
Message-ID: <217132.c1521832132@nixpkgs.nixlore.dev>
In-Reply-To: <217132@nixpkgs.nixlore.dev>
References: <217132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217132#issuecomment-1521832132
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the NixOS test by adjusting the name of the plugin

Added a patch for pptpd to fix the build. I have not tested anything at run-time though.

The rename of the `rp-pppoe` plugin to `pppoe` should be documented in the release notes, as this is a breaking change in users' configs
