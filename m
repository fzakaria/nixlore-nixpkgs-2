From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Sun, 30 Jul 2023 12:31:55 +0000
Message-ID: <160346.c1657128097@nixpkgs.nixlore.dev>
In-Reply-To: <160346@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#issuecomment-1657128097
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's mostly about getting a uniform build experience (e.g. a checkPhase with manifest checks and maybe hassfest) going, before we accept lots of custom components into nixpkgs. 

https://github.com/graham33/nur-packages/tree/master/pkgs/build-support/build-home-assistant-custom-component
