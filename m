From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Use --without-system-libnumbertext instead of --disable-libnumbertext
Date: Sun, 06 Dec 2020 19:36:25 +0000
Message-ID: <103185.c739551800@nixpkgs.nixlore.dev>
In-Reply-To: <103185@nixpkgs.nixlore.dev>
References: <103185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103185#issuecomment-739551800
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason for not merging this yet? As mentioned in Tor's commit message, using --disable-libnumbertext results in a buggy build: "disabling it broke the ordinal page (etc) numbering feature". So would be nice to get this into 7.0.
