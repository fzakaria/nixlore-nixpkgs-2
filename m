From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafdrop: init at 3.29.0
Date: Tue, 08 Mar 2022 18:20:13 +0000
Message-ID: <162742.r903388805@nixpkgs.nixlore.dev>
In-Reply-To: <162742@nixpkgs.nixlore.dev>
References: <162742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162742#pullrequestreview-903388805
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why don't you use the `buildMaven` function instead if two invocations?
Additionally I think you should specify the jre version. Kafka needs v11.
