From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafka: remove old versions
Date: Thu, 03 Dec 2020 10:39:47 +0000
Message-ID: <105781.c737858309@nixpkgs.nixlore.dev>
In-Reply-To: <105781@nixpkgs.nixlore.dev>
References: <105781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105781#issuecomment-737858309
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this will definitely cause eval errors if someone is using those. However, nobody should be running such ancient software so I consider this a good thing.

Having aliases is probably quite dangerous because one needs to perform some manual steps when upgrading.
