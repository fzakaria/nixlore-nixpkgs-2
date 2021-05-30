From: "Djelibeybi" <Djelibeybi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Sun, 30 May 2021 03:14:29 +0000
Message-ID: <119856.c850932748@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#issuecomment-850932748
X-GitHub-Login: Djelibeybi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's both useful and possible to publish NixOS images to the [Oracle Cloud Marketplace](https://cloudmarketplace.oracle.com/marketplace/en_US/homeLinkPage). This will make it available to all Oracle Cloud users via the Create Instance dialog on the Console, as well as via the API or SDK.

Edited to add that publishing to the Marketplace allows the image to take advantage of our metadata service to allow for deeper cloud-init integration and other tooling.
