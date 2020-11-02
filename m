From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 -> 20.09: Unexpected change in behaviour of wpa_supplicant
Date: Mon, 02 Nov 2020 12:45:08 +0000
Message-ID: <102457.c720449580@nixpkgs.nixlore.dev>
In-Reply-To: <102457@nixpkgs.nixlore.dev>
References: <102457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102457#issuecomment-720449580
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be fair, it seems (8e3da733b15a3c835305d0ba99e33ab33b4ce2d1) there is already warning that the file is not being used.
In any case, I don't it's a good idea to change /etc manually while using NixOS. If you are doing so because of the concern of storing the password/PSKs inside the Nix store, I guess it's a good time to add an option for external storage of passwords.
