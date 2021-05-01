From: "ookhoi" <ookhoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sat, 01 May 2021 11:11:25 +0000
Message-ID: <109561.c830614714@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-830614714
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About to test your latest changes.

One question: why does `disable_federation` default to `true` ?

The suggested default seems to be `false`
https://github.com/matrix-org/dendrite/blob/464b908bd0c13854b3f6b9a17467f39e0608dc08/dendrite-config.yaml#L65
