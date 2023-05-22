From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Mon, 22 May 2023 05:37:39 +0000
Message-ID: <207115.c1556566886@nixpkgs.nixlore.dev>
In-Reply-To: <207115@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#issuecomment-1556566886
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Silver-Golden I have it working. You need to have a freeipa server set up. This PR only adds the client and a module for client configuration. You need to enroll once. The reason there isn't auto-enroll is becuase you need a password for an ipa account which is allowed to enroll users.

If you want, I can share my freeipa-server and auto-enroll nix scripts.
