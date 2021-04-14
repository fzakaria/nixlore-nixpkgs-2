From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run cache requires sudo to remove
Date: Wed, 14 Apr 2021 18:31:27 +0000
Message-ID: <119442.c819741055@nixpkgs.nixlore.dev>
In-Reply-To: <119442@nixpkgs.nixlore.dev>
References: <119442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119442#issuecomment-819741055
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I can't reproduce
2. How can appimage-run create files owned by root if you run it as your user?
I think you ran appimage-run as sudo withouth resetting HOME or XDG_WHATEVER_DIR.
