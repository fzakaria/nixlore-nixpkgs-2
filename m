From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cypress: EACCESS when running project in browser
Date: Mon, 06 Sep 2021 05:48:52 +0000
Message-ID: <122425.c913361248@nixpkgs.nixlore.dev>
In-Reply-To: <122425@nixpkgs.nixlore.dev>
References: <122425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122425#issuecomment-913361248
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: I am not using Cypress, but I just checked the issue.

As a workaround `chmod u+w ~/.config/Cypress/cy/production/browsers/chrome-stable/interactive/CypressExtension` made the error go away. I am not sure though if Cypress' thing actually worked.
