From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sat, 20 Jun 2020 14:11:38 +0000
Message-ID: <89572.c647000803@nixpkgs.nixlore.dev>
In-Reply-To: <89572@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#issuecomment-647000803
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This suffers of the same problem reported in #86952.
> Try building the manual and looking at the "Options" section of unbound.
> 
> You should add a description to the types with
> 
> ```
> // { description = "some useful description"; } 
> ```

I did build the manual before submitting my PR. All options have a description. Can you expand on what you think is wrong?

Is it the fact that the type name isn't clear for the `services.unbound.settings.*` options:

> Type: attribute set of signed integer or string or boolean or floating point number or list of signed integer or string or boolean or floating point numberss

EDIT: Also, I don't think you linked the right PR, that's an Inkscape update
