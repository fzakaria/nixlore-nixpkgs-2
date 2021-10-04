From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: init at 3.88.4
Date: Mon, 04 Oct 2021 01:50:30 +0000
Message-ID: <139454.c933082428@nixpkgs.nixlore.dev>
In-Reply-To: <139454@nixpkgs.nixlore.dev>
References: <139454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139454#issuecomment-933082428
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doing a `nox-review pr 139454` gives me a mismatched checksum:

They updated the version (now it is 3.88.4). The main issue is that their AppImage download link goes directly to the release version (no version is specified on the URL), which makes it troublesome if there is an update.
