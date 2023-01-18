From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk: Failed to CreateInstance in ICD 0. Skipping ICD.
Date: Wed, 18 Jan 2023 16:23:24 +0000
Message-ID: <211408.c1387343417@nixpkgs.nixlore.dev>
In-Reply-To: <211408@nixpkgs.nixlore.dev>
References: <211408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211408#issuecomment-1387343417
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! That was it! As soon as I disabled the integrated GPU from UEFI, it started working properly. The odd thing is that I used a different distro to test this and there it worked, probably because I used linux 5.15 that doesn't recognize gfx1036 at all.
