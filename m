From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: fix impurity
Date: Thu, 05 May 2022 02:25:10 +0000
Message-ID: <171480.c1118105004@nixpkgs.nixlore.dev>
In-Reply-To: <171480@nixpkgs.nixlore.dev>
References: <171480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171480#issuecomment-1118105004
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked and it looks very unlikely that `autoPatchelf` can handle PE or Mach-O files. But being mindful of other types of files store paths can be hiding in is wise.

I actually ran into this problem on something I can't share and there I had to unzip all the .jar files, `autoPatchelf` them, then re-zip them. So that might even be necessary in some cases.
