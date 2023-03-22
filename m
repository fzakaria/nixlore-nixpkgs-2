From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Wed, 22 Mar 2023 03:01:54 +0000
Message-ID: <222376.c1478855674@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1478855674
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we have 140 providers, 137 work as is and 3 require a single line fix.

This adds a bunch of complexity that will only be of immediate benefit to one or two providers and will quite likely be of little benefit long term while increasing the overall maintenance burden.
