From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphonenumber, pn: bump and fix build on darwin
Date: Thu, 18 Nov 2021 20:57:53 +0000
Message-ID: <146508.c973264994@nixpkgs.nixlore.dev>
In-Reply-To: <146508@nixpkgs.nixlore.dev>
References: <146508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146508#issuecomment-973264994
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm... I think this might break `evolution-data-server` for me on aarch64-linux.

Ok, I just thought that since `libphonenumber` has not been updated in almost two years (68c783cde5a),  it was appropriated to update now for the 21.11 release.

If it breaks things, I can  just re-push this with only the fix for darwin, without bumping `libphonenumber`.
