From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use binary wrapper instead of shell wrapper for PHP
Date: Sun, 28 May 2023 10:01:07 +0000
Message-ID: <234431.c1566057825@nixpkgs.nixlore.dev>
In-Reply-To: <234431@nixpkgs.nixlore.dev>
References: <234431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234431#issuecomment-1566057825
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lstrojny Yeah, no, it just causes more work for everyone because currently I have no idea what's done or not other than that it's built on aarch64-darwin. Great. It built on one platform. What about the other three supported platforms?

Then, were any tests executed? Did they work? This is why we have the template: https://github.com/NixOS/nixpkgs/blob/master/.github/PULL_REQUEST_TEMPLATE.md, to make it clear for maintainers to know what's done or not.

Why doesn't it the commit message follow the contribution guidelines? That's one of the checkboxes in the template and it's linked here: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md, the submitting changes section does provide clear examples of the guidelines.
