From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.60.0 -> 1.61.0
Date: Sat, 21 May 2022 10:33:18 +0000
Message-ID: <173631.c1133596974@nixpkgs.nixlore.dev>
In-Reply-To: <173631@nixpkgs.nixlore.dev>
References: <173631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173631#issuecomment-1133596974
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Smaug123 many of these packages don't even depend on Rust. Sorry but this is just not useful at all.
I would rather not block this for a long time because of aarch64-darwin failures. If anyone can deliver actually useful failure reports on aarch64-darwin we could keep 1.60 packaged and as default for aarch64-darwin.
Otherwise I would merge this as-is.
