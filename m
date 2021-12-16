From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.05] tsm-client: 8.1.8.0 -> 8.1.13.3 (security update)
Date: Thu, 16 Dec 2021 18:43:20 +0000
Message-ID: <150591.c996081533@nixpkgs.nixlore.dev>
In-Reply-To: <150591@nixpkgs.nixlore.dev>
References: <150591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150591#issuecomment-996081533
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New branch, based on update in https://github.com/NixOS/nixpkgs/pull/138386:

* Rebased onto fresh `release-21.05` (7da8092d46ef68dca91979fa0d922d4bcf74b4f0)
* Uses `lib.versions` to generate the download URL
* Updated `meta.homepage` as the previous value is now a redirect to the new value
