From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb attribute should refer to a newer version
Date: Sat, 07 May 2022 21:47:07 +0000
Message-ID: <155121.c1120298542@nixpkgs.nixlore.dev>
In-Reply-To: <155121@nixpkgs.nixlore.dev>
References: <155121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155121#issuecomment-1120298542
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another point to this, I would drop 3.4 and 3.6 since they are long been EOLed (https://www.mongodb.com/support-policy/lifecycles), the downside to that is, 3.4 is the only one that hydra build.

I would like to drop 4.0 too, but its EOL date is too recent.

Pinging @bluescreen303 @offline @cstrahan @kfiz @otavio @bachp @andersk to help in decision.
