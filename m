From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox on nixos-21-05: Tabs immediatly crash
Date: Mon, 14 Jun 2021 09:58:32 +0000
Message-ID: <126602.c860559076@nixpkgs.nixlore.dev>
In-Reply-To: <126602@nixpkgs.nixlore.dev>
References: <126602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126602#issuecomment-860559076
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neumantm Do you have a lot of fonts installed? That was part of why it happened for me.

I have a workaround ([from a chat on the Mozilla Matrix](https://matrix.to/#/!gTeEstkMlPUdxvIdCE:mozilla.org/$ypZE5gfT6-qkm8zEe2Jnu5oOQY3KC3aUt0fYYlv_7jg?via=mozilla.org&via=matrix.org&via=privacytools.io)): change `gfx.e10s.font-list.shared` to `false` in `about:config`; or you can use Firefox Beta, Developer Edition, or Nightly, since they have the [bug fixed](https://bugzilla.mozilla.org/show_bug.cgi?id=1664151).
