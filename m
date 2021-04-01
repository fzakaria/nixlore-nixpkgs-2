From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Thu, 01 Apr 2021 17:53:50 +0000
Message-ID: <116074.c812072080@nixpkgs.nixlore.dev>
In-Reply-To: <116074@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#issuecomment-812072080
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested by this module as well. I'm looking forward getting this to NixPkgs.

----------------------------------

Apart from Flokli's comments, I was also a bit concerned about the v8 major version bump. I made a quick search in NixPkgs to see what's depending on that:

```
- proglodyte-wasm => seems abandonned
- rq => active-ish, last updated in february 2020
- There's a v8 R module
- There's a libv8 ruby gem
- plv8 => active-ish, last updated in July 2020
```

I don't see any widely used dependency here. Worst case scenario we'll break a leaf.
