From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 78.13.0 -> 91.0 and use firefox expression
Date: Thu, 12 Aug 2021 07:52:33 +0000
Message-ID: <130116.c897425595@nixpkgs.nixlore.dev>
In-Reply-To: <130116@nixpkgs.nixlore.dev>
References: <130116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130116#issuecomment-897425595
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Reduced the closure overhead a bit, but some of the newly added references add useful functionality like playback of HTML5 videos in mails actually works now with sound like one would expect. I left those improvements in with a <100M closure size increase
- Added back external gpg support
- Updated to 91.0 release
