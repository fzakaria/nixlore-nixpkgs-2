From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] make{,Binary}Wrapper: some cleanups
Date: Wed, 11 May 2022 23:38:46 +0000
Message-ID: <172366.c1124385877@nixpkgs.nixlore.dev>
In-Reply-To: <172366@nixpkgs.nixlore.dev>
References: <172366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172366#issuecomment-1124385877
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the extractCmd you added, the path should probably be escaped properly here (in case it contains spaces):
https://github.com/NixOS/nixpkgs/blob/71637916319afa4aa752fa158f4eca392c937069/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh#L336-L337

Like what is happening here:
https://github.com/NixOS/nixpkgs/blob/71637916319afa4aa752fa158f4eca392c937069/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh#L391
