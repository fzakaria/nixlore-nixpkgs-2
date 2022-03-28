From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make implications of `security.pam.yubico.enable` more obvious
Date: Mon, 28 Mar 2022 18:38:41 +0000
Message-ID: <166076.c1081006426@nixpkgs.nixlore.dev>
In-Reply-To: <166076@nixpkgs.nixlore.dev>
References: <166076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166076#issuecomment-1081006426
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mis-clicked.

@MalteT Thanks for verifying that there is a good replacement. I think we could deprecate all of them and add a message for them with the replacement and some hints on which pam-services to enable. I quickly skimmed the module and it seems like most of these have a replacement. I think we could deprecate the remaining ones without a replacement for now if it's too hard to add the replacement.
