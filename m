From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: 0.17.0 -> 0.18.0
Date: Fri, 16 Dec 2022 11:48:37 +0000
Message-ID: <205418.c1354617618@nixpkgs.nixlore.dev>
In-Reply-To: <205418@nixpkgs.nixlore.dev>
References: <205418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205418#issuecomment-1354617618
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok. found. I had "shortcuts" enabled in the app. This seems to be based on the faulty npm libs mentioned in this bug 
https://github.com/th-ch/youtube-music/issues/872

deactivating it make the system to use the default system in chromium
