From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaper: 6.25 -> 6.28
Date: Wed, 31 Mar 2021 10:18:52 +0000
Message-ID: <118061.c810952739@nixpkgs.nixlore.dev>
In-Reply-To: <118061@nixpkgs.nixlore.dev>
References: <118061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118061#issuecomment-810952739
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great catch!
I've fixed the warnings related to desktop integration.
The remaining `rmdir` failures are caused by the install script trying to remove directories with an incorrect capitalization (see https://forum.cockos.com/showpost.php?p=2414665&postcount=4). I assume that these errors will be fixed in a future version.
