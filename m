From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move GCE config to google-guest-agent
Date: Wed, 12 Jan 2022 20:33:30 +0000
Message-ID: <150837.c1011428374@nixpkgs.nixlore.dev>
In-Reply-To: <150837@nixpkgs.nixlore.dev>
References: <150837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150837#issuecomment-1011428374
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly upstream decided [against including our changes](https://github.com/GoogleCloudPlatform/guest-agent/issues/153). Given that, I propose to simplify the patch and just disable problematic features while changing minimal number of lines. This way the patch will be easier to maintain out-of-tree. @NinjaTrappeur what do you think?
