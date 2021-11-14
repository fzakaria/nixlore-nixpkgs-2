From: "millerjason" <millerjason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-configurable: rename from vim_configurable
Date: Sun, 14 Nov 2021 03:24:41 +0000
Message-ID: <145351.c968198602@nixpkgs.nixlore.dev>
In-Reply-To: <145351@nixpkgs.nixlore.dev>
References: <145351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145351#issuecomment-968198602
X-GitHub-Login: millerjason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect a number of people use vim_configurable today for customization.  Even with the alias, these types of changes are best accomplished as a holistic upgrade across all legacy packages to the new convention.  That way users can follow a single rule rather than having to consider variants that might change piecemeal over releases.

The quoted text does not seem to imply that there is imminent need for this remediation, although the new-style convention does appear more prominently.  Is this part of a broader effort to do a cleanup or is there some other motivation?
