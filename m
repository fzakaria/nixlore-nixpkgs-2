From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 21.11
Date: Fri, 19 Nov 2021 22:47:35 +0000
Message-ID: <144627.c974522115@nixpkgs.nixlore.dev>
In-Reply-To: <144627@nixpkgs.nixlore.dev>
References: <144627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144627#issuecomment-974522115
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created #146494 and #146667 to fix these darwin builds on Hydra, where the tests cannot write to `/tmp`:

- proj: https://hydra.nixos.org/build/158283234
- m3u8: https://hydra.nixos.org/build/157643942

But now I found that a few days before they were working (the logical conclusion is that `/tmp` was writable)

- proj: https://hydra.nixos.org/build/158006302
- m3u8: https://hydra.nixos.org/build/157042319

Then, what's the environment on Hydra? I cannot find any information, or I don't know where to search. Is `/tmp` writable and there was a configuration error, or it's not supposed to be writable?
