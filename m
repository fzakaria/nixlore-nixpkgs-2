From: "pietdevries94" <pietdevries94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-spicified: init
Date: Sat, 06 Feb 2021 11:01:06 +0000
Message-ID: <111946.c774448373@nixpkgs.nixlore.dev>
In-Reply-To: <111946@nixpkgs.nixlore.dev>
References: <111946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111946#issuecomment-774448373
X-GitHub-Login: pietdevries94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably want a derivation somewhere and a version number. Also the commits should be squashed together and follow the contributing guide.

I have squashed the commits. However, I have questions about the correct way to make a separate derivation and the version number, because this package is merely a modification of the Spotify derivation.

Do I have to make a derivation in which I copy everything over from Spotify and apply Spicetify-Cli to it?

And do I have to use the Spotify version as the version of the derivation, a combination of the Spotify and Spicetify version or an arbitrary 1.0?

I'm truly not sure about the first question, but I feel like the version should at least include the Spotify version
