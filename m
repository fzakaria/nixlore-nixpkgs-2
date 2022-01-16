From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect support for `mkstemp` family of functions
Date: Sun, 16 Jan 2022 15:52:58 +0000
Message-ID: <155154.c1013900899@nixpkgs.nixlore.dev>
In-Reply-To: <155154@nixpkgs.nixlore.dev>
References: <155154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155154#issuecomment-1013900899
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, I've just realized that `mkstemp` modifies the string with the chosen filename, so that will have to be forwarded back to the caller.
