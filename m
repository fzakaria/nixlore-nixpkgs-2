From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilium-desktop: remove duplicate desktop item
Date: Sat, 09 Apr 2022 11:39:59 +0000
Message-ID: <159673.c1093946264@nixpkgs.nixlore.dev>
In-Reply-To: <159673@nixpkgs.nixlore.dev>
References: <159673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159673#issuecomment-1093946264
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst , you were right about applying the patch incorrectly. I used another approach where I extract the `.asar` archive where the source code is, apply the patch there and pack it back in. It appears to be working, in the sense that there is no longer a shortcut created by the `trilium` desktop application in `~/.local/share/applications`.
