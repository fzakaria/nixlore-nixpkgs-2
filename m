From: "d4nj1" <d4nj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlpui: init at 1.5.0
Date: Sat, 08 Apr 2023 08:59:38 +0000
Message-ID: <188278.c1500829795@nixpkgs.nixlore.dev>
In-Reply-To: <188278@nixpkgs.nixlore.dev>
References: <188278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188278#issuecomment-1500829795
X-GitHub-Login: d4nj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that TLP-UI needs an intrinsic default file on runtime and therefore it won't run properly when just deactivated as suggested in https://github.com/d4nj1/TLPUI/pull/112/files
Maybe the application will start then but it won't show the proper default configs at least for TLP versions 1.3 and onwards. As suggested in https://github.com/d4nj1/TLPUI/issues/86#issuecomment-1215614295 I could probably add some fallback for Nix packages but other than that you would have to patch this file yourself before creating the Nix package. I will not accept https://github.com/d4nj1/TLPUI/pull/112/files.
