From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run cache requires sudo to remove
Date: Wed, 14 Apr 2021 18:00:28 +0000
Message-ID: <119442.c819721162@nixpkgs.nixlore.dev>
In-Reply-To: <119442@nixpkgs.nixlore.dev>
References: <119442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119442#issuecomment-819721162
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found that is an issue with extracting AppImages in general (not just on Nix). I think it's a file permissions issue where extracted files say they are owned by `root`.
