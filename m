From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 23 Feb 2021 21:58:36 +0000
Message-ID: <91291.c784541807@nixpkgs.nixlore.dev>
In-Reply-To: <91291@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#issuecomment-784541807
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the last push (63ff41b2be8a6f6aa432e4e0bde257ea8ce38890) I added `meta.hydraPlatforms = [ ]` to the wrapper, because only the `baseLib` derivation needs to be built by Hydra.
