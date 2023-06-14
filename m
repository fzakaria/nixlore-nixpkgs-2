From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Wed, 14 Jun 2023 22:41:12 +0000
Message-ID: <236295.c1592086589@nixpkgs.nixlore.dev>
In-Reply-To: <236295@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#issuecomment-1592086589
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to use this PR and set `services.lemmy.database.uri` to use the unix domain socket. You're hitting https://github.com/LemmyNet/lemmy/issues/2945. Make sure you've added the NixOS module for Lemmy from your base system to `disabledModules`.

For example: https://or.computer.surgery/charles/servy-fleet/-/commit/b9279669a047ec75ad49c8abef0b6e4418de4c44
