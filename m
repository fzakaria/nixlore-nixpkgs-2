From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: extraApps url file caching error
Date: Thu, 28 Apr 2022 23:51:47 +0000
Message-ID: <170719.c1112756145@nixpkgs.nixlore.dev>
In-Reply-To: <170719@nixpkgs.nixlore.dev>
References: <170719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170719#issuecomment-1112756145
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's just the way nix works. I've already used to that in order to force download of a new version for my package or overlay I have to mess with a hash. Then nix will actually try to download new version instead of using cached data, report a hash mismatch and then I replace previous hash with new correct one.
