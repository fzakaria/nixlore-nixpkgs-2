From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Refactor to have the different versions as separate files
Date: Fri, 06 Nov 2020 06:35:38 +0000
Message-ID: <102818.c722902649@nixpkgs.nixlore.dev>
In-Reply-To: <102818@nixpkgs.nixlore.dev>
References: <102818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102818#issuecomment-722902649
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some elipsises in the function declarations seems fix it, then I got the same output of unit as before these changes.

This wasn't needed before because we called the `default.nix` with a very generic set of arguments, then we got the attribute back and did the override on it. Now we call the attribute more directly instead of inheriting it from the output of another function.
