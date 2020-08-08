From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: add patch so include files can be found by dependent packages
Date: Sat, 08 Aug 2020 18:42:08 +0000
Message-ID: <94875.c670960680@nixpkgs.nixlore.dev>
In-Reply-To: <94875@nixpkgs.nixlore.dev>
References: <94875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94875#issuecomment-670960680
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@haslersn because `cgal` in [all-packages](https://github.com/NixOS/nixpkgs/blob/dd25bb756a305df1b0476ad192446135cbc3fe61/pkgs/top-level/all-packages.nix#L11681) references `cgal_4`. Presuming you want `cgal_5` you have to type that specifically.
