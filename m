From: "wolfsprite" <wolfsprite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pleroma: `pleroma_ctl instance gen` fails due to missing COOKIE file
Date: Sun, 18 Dec 2022 10:50:16 +0000
Message-ID: <170805.c1356771516@nixpkgs.nixlore.dev>
In-Reply-To: <170805@nixpkgs.nixlore.dev>
References: <170805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170805#issuecomment-1356771516
X-GitHub-Login: wolfsprite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to start the NixOS pleroma module while its config is missing:
`error: The option 'services.pleroma.configs' is used but not defined.`

and the description in the configs option for the [pleroma module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/pleroma.nix ) sent me to the Pleroma section of the NixOS manual:
` Have a look to Pleroma section in the NixOS manual for more informations.` 

However, [the first instruction there](https://nixos.org/manual/nixos/stable/index.html#module-services-pleroma) resulted in the failing to generate due to missing COOKIE error: 
`pleroma_ctl instance gen --output config.exs --output-psql setup.psql`
`cat: /nix/store/4hwmq96g9qb2dbvmfssnvppsafjwnx2x-pleroma-2.4.3/releases/COOKIE: No such file or directory`

so I'm a little lost on how to get the module running in the first place if I'm unable to generate the necessary configs for it, and I ended up here while searching duckduckgo for the no such COOKIE message.
