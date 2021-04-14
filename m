From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run cache requires sudo to remove
Date: Wed, 14 Apr 2021 18:33:44 +0000
Message-ID: <119442.c819742451@nixpkgs.nixlore.dev>
In-Reply-To: <119442@nixpkgs.nixlore.dev>
References: <119442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119442#issuecomment-819742451
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien I think the files keep their ownership when converted to an AppImage, some of which were originally created as root.
