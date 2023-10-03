From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: 1.23.0 -> 1.24.2
Date: Tue, 03 Oct 2023 21:17:31 +0000
Message-ID: <258683.r1656147445@nixpkgs.nixlore.dev>
In-Reply-To: <258683@nixpkgs.nixlore.dev>
References: <258683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258683#pullrequestreview-1656147445
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] deployed to x86_64, aarch64, checked the basic functionality and the Mangadex and Komga integrations 👍️
- [x] read the [changelog](https://gitlab.com/valos/Komikku/-/releases) and don't see anything that would require any more significant packaging changes

note that the keyring code seems to have gone through some refactoring: i found that my Komga credentials were forgotten across this update but after i re-enter them in the settings page they're correctly remembered.

i do wonder why r-ryantm didn't automatically make the PR for this. actually, i don't see that it's ever opened a PR for komikku: our `updateScript` is perhaps not correct.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
