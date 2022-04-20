From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: josm: Scripting plugin clipboard fails with `IllegalAccessException`
Date: Wed, 20 Apr 2022 16:03:41 +0000
Message-ID: <169233.c1104109769@nixpkgs.nixlore.dev>
In-Reply-To: <169233@nixpkgs.nixlore.dev>
References: <169233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169233#issuecomment-1104109769
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that JOSM [ships with](https://github.com/JOSM/josm/blob/18433/native/josm.jnlp#L23) a handful of these holes punched. So maybe this ultimately needs to be worked out between JOSM and the scripting plugin? (And Debian has made some decision to insulate the user from that until it’s resolved?)
