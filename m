From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synapse will not start if services.matrix-synapse.settings.trusted_key_servers does not specify verify_keys
Date: Sat, 12 Mar 2022 21:00:52 +0000
Message-ID: <163669.c1065961875@nixpkgs.nixlore.dev>
In-Reply-To: <163669@nixpkgs.nixlore.dev>
References: <163669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163669#issuecomment-1065961875
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Ideally if not set the resulting config file would omit the `verify_keys` key entirely, but I'm not sure how easy that would be. An empty attrset is a fine compromise, as it seems to have the same effect.
