From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickup: init at 3.1.2
Date: Mon, 02 Jan 2023 17:09:05 +0000
Message-ID: <208733.c1369098895@nixpkgs.nixlore.dev>
In-Reply-To: <208733@nixpkgs.nixlore.dev>
References: <208733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208733#issuecomment-1369098895
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. Although it _might_ be better to refactor `src` like
> 
> https://github.com/NixOS/nixpkgs/blob/8ff7b290e6dd47d7ed24c6d156ba60fc3c83f100/pkgs/tools/networking/ookla-speedtest/default.nix#L7-L27

I've found both structures in nixpkgs and decided to go with this since having just one `fetchurl` looks clearer IMO.
