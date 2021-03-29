From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Mon, 29 Mar 2021 11:47:28 +0000
Message-ID: <116074.c809313598@nixpkgs.nixlore.dev>
In-Reply-To: <116074@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#issuecomment-809313598
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work done since the last update:
- Implemented support for incoming email, using Discourse's [mail-receiver](https://github.com/discourse/mail-receiver)
- Implemented support for declarative site setting defaults, i.e. defining the default values for the settings you can change through the admin UI
- Support arbitrary secrets for site settings
- Change the `settings`-options to be more in line with [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)
- Test outgoing and incoming email in the test
- Update the manual entry
- Added to release notes

This is pretty much all I can think of to implement, so I think this is done and ready to be merged now.
