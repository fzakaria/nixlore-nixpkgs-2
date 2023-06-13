From: "boozedog" <boozedog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 4.10.1 -> 4.14.2
Date: Tue, 13 Jun 2023 11:17:00 +0000
Message-ID: <237039.c1589094109@nixpkgs.nixlore.dev>
In-Reply-To: <237039@nixpkgs.nixlore.dev>
References: <237039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237039#issuecomment-1589094109
X-GitHub-Login: boozedog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol per our discussion I've re-added the matomo-beta version. Interested to hear from @twey if there's any concern here.

Re-tested using
```sh
nix build .#nixosTests.matomo.matomo
nix build .#nixosTests.matomo.matomo-beta
```

I've got the non-beta version running live on production:

![image](https://github.com/NixOS/nixpkgs/assets/1410808/5e56431b-0573-45d5-814f-0217d00d3fe3)
