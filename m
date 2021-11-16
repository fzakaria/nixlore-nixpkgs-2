From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mani cli tool
Date: Tue, 16 Nov 2021 18:34:12 +0000
Message-ID: <146157.c970556321@nixpkgs.nixlore.dev>
In-Reply-To: <146157@nixpkgs.nixlore.dev>
References: <146157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146157#issuecomment-970556321
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto That's a great suggestion. I added a snippet that I found in another go package called `jump` to generate the autocomplete.

@legendofmiracles  Updates applied from your suggestions.

Thank you both for the review. I am struggling to verify that the changes work correctly though. For the autocomplete I tried `nix-env -f $NIXPKGS -iA mani` but I wasn't able to get the autocomplete to work. To test the git change I tried uninstalling git locally and then adding the `buildInputs` but mani wouldn't actually clone repos unless I specifically had git installed. I'm still fairly new to packaging so your feedback is appreciated.
