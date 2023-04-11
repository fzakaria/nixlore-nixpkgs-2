From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: Update for GNOME 44
Date: Tue, 11 Apr 2023 10:49:57 +0000
Message-ID: <225381.c1503101535@nixpkgs.nixlore.dev>
In-Reply-To: <225381@nixpkgs.nixlore.dev>
References: <225381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225381#issuecomment-1503101535
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure about what to do with the old extensions that have custom patches. I fear that some of them will get an update again eventually, so we'll have to re-add the patches which is annoying.

One solution could be to modify the `patchExtension` function to not fail when the extension is not there anymore, but I'm usually not a fan of silently doing nothing on failure.
