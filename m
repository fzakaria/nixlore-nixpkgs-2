From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: toml format test broken after staging-next
Date: Thu, 07 Apr 2022 10:56:11 +0000
Message-ID: <167681.c1091586279@nixpkgs.nixlore.dev>
In-Reply-To: <167681@nixpkgs.nixlore.dev>
References: <167681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167681#issuecomment-1091586279
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As `remarshal` relies on `tomlkit` it seems like a reasonable assumption. Can you create an issue over at https://github.com/sdispater/tomlkit/issues if this is problematic? I didn't immediately spot anything in the release notes.

On second look, could be https://github.com/sdispater/tomlkit/pull/175.
