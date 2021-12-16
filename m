From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.11] tsm-client: 8.1.8.0 -> 8.1.13.3 (security update)
Date: Thu, 16 Dec 2021 18:42:21 +0000
Message-ID: <150590.c996080911@nixpkgs.nixlore.dev>
In-Reply-To: <150590@nixpkgs.nixlore.dev>
References: <150590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150590#issuecomment-996080911
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New branch, based on update in https://github.com/NixOS/nixpkgs/pull/138386:

* Rebased onto fresh `release-21.11` (35ed93a9573752ba02eb282d15e702fca5138072)
* Uses `lib.versions` to generate the download URL
* Updated `meta.homepage` as the previous value is now a redirect to the new value
