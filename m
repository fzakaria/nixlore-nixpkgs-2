From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Sun, 26 May 2024 20:19:38 +0000
Message-ID: <188086.c2132385099@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-2132385099
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really see the advantage of having support for extension management in the nixos module

The point is that the enterprise policy (an _out-of-the-box_ feature of chromium) could actually work properly. As is, you cannot install extensions via `ExtensionInstallForceList`, nor can you install extensions that are present in that list manually (via downloading + drag-and-drop). In regular chromium, the update URL in `ExtensionInstallForceList` will get read properly and used; in ungoogled-chromium it is apparently ignored.

Whether this _particular_ PR's solution to the problem is appropriate is another topic of course. But HM is irrelevant here, this is not a user-level policy, so user-level config is firmly off-topic.
