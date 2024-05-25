From: "dvtkrlbs" <dvtkrlbs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tuist
Date: Sat, 25 May 2024 18:37:21 +0000
Message-ID: <166545.c2131387465@nixpkgs.nixlore.dev>
In-Reply-To: <166545@nixpkgs.nixlore.dev>
References: <166545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166545#issuecomment-2131387465
X-GitHub-Login: dvtkrlbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar requirement looked into packaging it but the highest supported swift version on nixpkgs is 5.8. and the last handful versions of tuist requires 5.10. #256956 there is an existing but stalled attempt for updating to 5.9.2 and I am assuming it would be trivial to push the swift package to 5.10 once that merges.
