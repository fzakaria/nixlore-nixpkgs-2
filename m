From: "davisrichard437" <davisrichard437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.abjad: init at 3.19
Date: Sat, 09 Sep 2023 21:03:10 +0000
Message-ID: <254114.c1712611040@nixpkgs.nixlore.dev>
In-Reply-To: <254114@nixpkgs.nixlore.dev>
References: <254114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254114#issuecomment-1712611040
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another design question: I've included the `lilypond` as a runtime dependency in `propagatedBuildInputs`, as some of the library's functionality relies on the presence of the `lilypond` binary. Is this okay, should it be in a different attribute, or should the user have to install it themselves?
