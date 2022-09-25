From: "isomorpheme" <isomorpheme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.copySystemConfiguration + flake = ThrownError
Date: Sun, 25 Sep 2022 18:16:24 +0000
Message-ID: <97252.c1257248758@nixpkgs.nixlore.dev>
In-Reply-To: <97252@nixpkgs.nixlore.dev>
References: <97252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97252#issuecomment-1257248758
X-GitHub-Login: isomorpheme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this should be a separate issue, but it'd be nice if there were a clearer / more context-appropriate error message in this case. It took me a moment to realise that `copySystemConfiguration` was the source of the problem, and I couldn't find this issue via search before I did.
