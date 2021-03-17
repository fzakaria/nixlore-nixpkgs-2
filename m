From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Wed, 17 Mar 2021 09:41:23 +0000
Message-ID: <116074.c800941463@nixpkgs.nixlore.dev>
In-Reply-To: <116074@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#issuecomment-800941463
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Thanks! Good points :+1: 

- I've renamed `extraConfig` to `settings` as suggested. I couldn't use your suggested change because it always prioritizes the settings in the `config` section for the merge, so I went with a simple name change instead.
- Yeah, it might be simple - I didn't look too deep into it. It just looked trickier than POP3 because they have a [separate service](https://github.com/discourse/mail-receiver) handling it and don't implement it in the docker container since ["it is very tricky to set up correctly"](https://github.com/discourse/discourse_docker#email) :sweat_smile: I can have a look at it, though - it would definitely be a nice addition :slightly_smiling_face:
