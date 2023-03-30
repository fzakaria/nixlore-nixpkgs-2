From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt-retrieval-plugin: init at unstable-2023-03-28
Date: Thu, 30 Mar 2023 20:36:53 +0000
Message-ID: <223955.r1365876145@nixpkgs.nixlore.dev>
In-Reply-To: <223955@nixpkgs.nixlore.dev>
References: <223955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223955#pullrequestreview-1365876145
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I only took a look at tiktoken, since I also packaged it today ([my-package](https://github.com/MayNiklas/nixpkgs/blob/8bc84b5aefadee1e7fc8d8d3176fff16b20ecb0a/pkgs/development/python-modules/tiktoken/default.nix)).
I commented what caught my eye (I'm not 100% sure myself on some details).

I personally wasn't able to get the tests to pass under Nix, but everything worked:
-> I also would disable the tests.
