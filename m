From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: enable build on darwin
Date: Thu, 24 Sep 2020 22:08:45 +0000
Message-ID: <98668.c698614320@nixpkgs.nixlore.dev>
In-Reply-To: <98668@nixpkgs.nixlore.dev>
References: <98668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98668#issuecomment-698614320
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `postPatch = <current contents> + optionalString stdenv.isDarwin ''...'';` should work.
