From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins: create scope and add some plugins
Date: Wed, 30 Dec 2020 17:01:34 +0000
Message-ID: <107834.c752690895@nixpkgs.nixlore.dev>
In-Reply-To: <107834@nixpkgs.nixlore.dev>
References: <107834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107834#issuecomment-752690895
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is however a breaking change. Should I remove the package alias?

Uhm, it's likely it was never used outside of the NixOS module.
I'd say to add a note in the release notes but keep the alias.
