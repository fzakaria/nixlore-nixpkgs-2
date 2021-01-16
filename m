From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: fix running wayland firefox built with LTO and some miscellaneous improvements
Date: Sat, 16 Jan 2021 20:33:33 +0000
Message-ID: <106617.c761634126@nixpkgs.nixlore.dev>
In-Reply-To: <106617@nixpkgs.nixlore.dev>
References: <106617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106617#issuecomment-761634126
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't care about Firefox anymore. Infact I purged it from my systems after the Firefox extensions garbage.

That is understandable, my apologies. I agree with your points and will keep them in mind.

I will be comfortable to converting non-LTO Firefox to use Clang but only after this PR gets merged (and some time passes). I want to rely on being able to fall back to a known working configuration, even if it deviates from upstream though I do agree we should not deviate from upstream, and would like to see non-LTO Firefox be built with Clang. As witnessed prior when Firefox built with LTO support was merged it was discovered it broke Wayland support (sorry). Being able to fall back to a known working configuration (hopefully) minimized the annoyance while I could spend the time working out the issue. As this PR goes it does bring nixpkg's Firefox closer to being built how upstream's Firefox is.
