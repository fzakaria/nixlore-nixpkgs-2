From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: 6.3 -> 6.4.2
Date: Fri, 04 Sep 2020 18:19:28 +0000
Message-ID: <97129.c687307284@nixpkgs.nixlore.dev>
In-Reply-To: <97129@nixpkgs.nixlore.dev>
References: <97129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97129#issuecomment-687307284
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This crashes for me without MESA_GL_VERSION_OVERRIDE=2.1 should we just add a wrapper for this to be always true?

I would be in favour, but I didn't feel qualified to make the call :).

I'll add it since I now heard from several people that it didn't work without it and did work with it, and I never heard from anyone that it did work without it.
