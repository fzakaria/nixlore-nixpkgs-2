From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cypress failed on test opening
Date: Mon, 06 Sep 2021 05:49:31 +0000
Message-ID: <136555.c913361476@nixpkgs.nixlore.dev>
In-Reply-To: <136555@nixpkgs.nixlore.dev>
References: <136555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136555#issuecomment-913361476
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: I am not using Cypress, but I just checked the issue.

As a workaround `chmod u+w ~/.config/Cypress/cy/production/browsers/chrome-stable/interactive/CypressExtension` made the error go away. I am not sure though if Cypress' thing actually worked.

----

Also, this might be a duplicate of #122425
