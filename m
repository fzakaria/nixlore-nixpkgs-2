From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terraform 0.13 providers update strategy
Date: Thu, 24 Sep 2020 15:19:04 +0000
Message-ID: <98652.c698412453@nixpkgs.nixlore.dev>
In-Reply-To: <98652@nixpkgs.nixlore.dev>
References: <98652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98652#issuecomment-698412453
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a discuss with @zimbatm who's proposed the following:

1. Since there is now an official provider registry. We can rewrite the update script to use that as a data source instead of GitHub. This would also give us with the provider source address.
2. Once we used the official registry we can use a similar approach to [this](https://github.com/numtide/generate-terraform-provider-shim/blob/38be151c4c24655317ad4f7f47fde7bcd873d8ea/provider_release.go#L71) to compute the path.

I was also incorrect about provider incompatibilities between versions, which is a relief :sweat_smile:
