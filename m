From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Tue, 20 Dec 2022 15:04:38 +0000
Message-ID: <201562.c1359529508@nixpkgs.nixlore.dev>
In-Reply-To: <201562@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#issuecomment-1359529508
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@znewman01 You'd think the Christmas period would make things quieter :)

I think we are broadly aligned with regards to your table of usage but I don't have time right now to properly integrate and test the warning behavior.
Despite this, I have cleaned up the unused functions in `flags.nix`

I am keen to get this into the hands of some other users and let us iterate from there if you are happy to leave the warnings for a future PR?
