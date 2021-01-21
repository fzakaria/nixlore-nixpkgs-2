From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appgate-sdp: 5.1.2 -> 5.3.2
Date: Thu, 21 Jan 2021 17:31:52 +0000
Message-ID: <110347.c764814344@nixpkgs.nixlore.dev>
In-Reply-To: <110347@nixpkgs.nixlore.dev>
References: <110347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110347#issuecomment-764814344
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 It's not uncommon that we loop over a list of files and do substituteInPlace with things that don't exist in all the files. Mostly because it's cleaner code and nicer. The warnings doesn't matter. It's more important with code that is easier to read. I see no need for @ymatsiuk to change that.
