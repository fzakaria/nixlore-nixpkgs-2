From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] libopenmpt: 0.6.4 -> 0.6.6
Date: Sat, 15 Oct 2022 15:54:34 +0000
Message-ID: <195996.c1279771883@nixpkgs.nixlore.dev>
In-Reply-To: <195996@nixpkgs.nixlore.dev>
References: <195996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195996#issuecomment-1279771883
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports aren't limited to security fixes…

![Bildschirmfoto von 2022-10-15 17-50-44](https://user-images.githubusercontent.com/23431373/195995750-cd91c463-a5ad-43f3-b0ae-f37a1ae6a506.png)

0.6.5 is a patch-level bump. Upstream maintains several minor releases simultaneously via patch releases, and stable & unstable were on the same minor release. There were some functional changes but they were fixes of incorrect audio delays & broken playback and not changes to the API or anything, so nothing I would consider breaking.
