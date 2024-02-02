From: "dacevedo12" <dacevedo12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensearch-cli cannot find java "in bundled sdk"
Date: Fri, 02 Feb 2024 18:09:48 +0000
Message-ID: <237057.c1924430034@nixpkgs.nixlore.dev>
In-Reply-To: <237057@nixpkgs.nixlore.dev>
References: <237057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237057#issuecomment-1924430034
X-GitHub-Login: dacevedo12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same error. opensearch-keystore calls the bundled opensearch-cli but fails as it is removed in the installPhase script.

From the message above, are you sure the bundled cli is a mistake? If so, can opensearch-keystore work with the separate cli package introduced in https://github.com/NixOS/nixpkgs/pull/277065?
