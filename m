From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pocket-casts fails to build due to out of date electron
Date: Mon, 14 Nov 2022 00:56:06 +0000
Message-ID: <175999.c1312902337@nixpkgs.nixlore.dev>
In-Reply-To: <175999@nixpkgs.nixlore.dev>
References: <175999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175999#issuecomment-1312902337
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ciferkey working on this. Right now I have found some issues with this new version (problems unpacking the deb, no `/opt` and probably need to create the `app.asar` file), but I hope to get them solved at least this week.
