From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Thu, 03 Nov 2022 07:05:46 +0000
Message-ID: <188086.c1301715992@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1301715992
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt I would say that's it fine for local use (and I'm doing that for most of my extensions actually, I only switched one extension to a dynamically generated key, sort of as a PoC). On second thought, while I'm a proponent of reproducible builds, I guess it might be okay in this situation - even for nixpkgs, I don't see much of a problem. Even caching still works fine. My next step is to publish an example in my [overlay](https://github.com/michaeladler/nur-packages). Then I will try to get some feedback and see what people think.
