From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 92 on Sway - Menus are invisible and freeze the whole UI
Date: Wed, 15 Sep 2021 21:59:19 +0000
Message-ID: <137649.c920411907@nixpkgs.nixlore.dev>
In-Reply-To: <137649@nixpkgs.nixlore.dev>
References: <137649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137649#issuecomment-920411907
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, the firefox-unwrapped package in my system has a different hash, namely `9lnp260dpxxpw8vl6psx57adv20i10km-firefox-unwrapped-92.0`. Compiling from the nixpkgs repo as you suggested does give me the version with the hash `by39zm9i4vhwd0i5pjnf4apf7lhqmpv9-firefox-unwrapped-92.0` as you stated, and this version does behave correctly in regards to the menus. Something really strange is happening with my system updates then. Adding to this, I only got the version with the "black vertical line" as I described above (I attached a screenshot for reference) after I garbage collected a few generations of testing, which really shouldn't happen if I'm understanding the way nix works correctly. In any case, this is not an issue related to the Firefox package itself.

![Screenshot](https://user-images.githubusercontent.com/6634716/133514116-96deaf22-15f1-42d2-917d-e3964576f292.png)
