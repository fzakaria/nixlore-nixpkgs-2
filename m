From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: fix missing icons (librsvg)
Date: Sat, 10 Oct 2020 08:53:55 +0000
Message-ID: <98116.c706514799@nixpkgs.nixlore.dev>
In-Reply-To: <98116@nixpkgs.nixlore.dev>
References: <98116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98116#issuecomment-706514799
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run a bisect and it seems the bad commit was
6c5983a291530f040deb97881e80cca373a5b29e.
EDIT:
Confirmed by reverting and rebuilding sc-controller. I'm not sure why that whould break svg support, though.
