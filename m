From: "pnacht" <pnacht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add the OpenSSF Scorecard GitHub Action
Date: Thu, 15 Sep 2022 14:22:17 +0000
Message-ID: <191328.c1248174099@nixpkgs.nixlore.dev>
In-Reply-To: <191328@nixpkgs.nixlore.dev>
References: <191328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191328#issuecomment-1248174099
X-GitHub-Login: pnacht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understood. If you want to study the different checks performed by the Action, just see [here](https://github.com/ossf/scorecard#scorecard-checks).

If after taking a look, you decide Scorecard adds value to nixpkgs, it's trivial to implement via the Actions tab ([link](https://github.com/NixOS/nixpkgs/actions/new?category=security&query=scorecards)).

And if you also wish to add the Scorecard badge to your README, just follow the instructions at the [Action's repo](https://github.com/ossf/scorecard-action#scorecard-badge).

And I'm sure the Scorecard team would be thrilled to get any feedback you might have, either as an [issue](https://github.com/ossf/scorecard/issues/new) or right here and I'll make sure to pass it on.
