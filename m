From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: use __noChroot to avoid permission errors
Date: Wed, 03 May 2023 08:47:51 +0000
Message-ID: <228696.c1532661101@nixpkgs.nixlore.dev>
In-Reply-To: <228696@nixpkgs.nixlore.dev>
References: <228696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228696#issuecomment-1532661101
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It never was pure. I'm not trying to fix it being impure, I'm trying to avoid a confusing error.

You are free to figure out a way to make this actually pure - which is impossible as far as I can tell - as you cannot even trust the same exact build of xcode to behave the same way on different hosts from my personal experience of doing ios/macos application builds for the last 5 years. So yeah, you are free to make your own PR to try to square that circle. I'm just trying to avoid a confusing error when `sandbox: relaxed` is set.
