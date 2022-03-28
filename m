From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make implications of `security.pam.yubico.enable` more obvious
Date: Mon, 28 Mar 2022 17:24:07 +0000
Message-ID: <166076.c1080939114@nixpkgs.nixlore.dev>
In-Reply-To: <166076@nixpkgs.nixlore.dev>
References: <166076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166076#issuecomment-1080939114
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MalteT For what pam service do you intend to use this? Can you tell me whether security.pam.services.<name>.yubicoAuth works instead. While I don't use this module I would think most people want this for logging in. I don't know if that is the "login" pam service. Would be great if you could test that and it would be awesome if you could create a PR that adds a deprecation message with hinting to the replacement if that's the case.
