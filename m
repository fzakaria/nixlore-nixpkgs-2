From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Sun, 06 Feb 2022 19:06:33 +0000
Message-ID: <158034.c1030894005@nixpkgs.nixlore.dev>
In-Reply-To: <158034@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#issuecomment-1030894005
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure that creating a top-level module `wordlist` is the way to go. Maybe it's best scoped under one of the existing ones, perhaps `environment`.

Sounds good to me.

The force push is not quite ready yet.  There's still a major problem with disambiguating between strings and paths.  I am trying to work it out.  So I've converted this to a draft.
