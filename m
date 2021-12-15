From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: create a step-ca user
Date: Wed, 15 Dec 2021 21:24:43 +0000
Message-ID: <150886.c995225003@nixpkgs.nixlore.dev>
In-Reply-To: <150886@nixpkgs.nixlore.dev>
References: <150886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150886#issuecomment-995225003
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now we still have the issue with UID reuse I think but I don't think that's fixable

When a user is created, his UID is written to a file `/var/lib/nixos/uid-map`. After deleting a user, the UID remains fixed in this file.
This shouldn't be a problem.
