From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Thu, 11 Feb 2021 14:37:40 +0000
Message-ID: <109393.c777506571@nixpkgs.nixlore.dev>
In-Reply-To: <109393@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#issuecomment-777506571
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse @SuperSandro2000 sorry for pinging you under this closed PR, but i have a question that i don't know how to solve:

there are some scripts in the bee package (e.g. bee-get-addr to extract the node's ethereum address) that have hardcoded paths to e.g. the dataDir. this is fine on distros where it's `/var/lib/bee`, and is unconfigurable. but with the current nixos service it is set/configured in the service, i.e. it's not available at the build time of the bee package that could substituteAll something.

how is this usually addressed? the service can export some variables? or this is just wrong and shouldn't be done by upstream? or just leave it as-is, and it will work for those who don't change the defaults?

or can you point me to an example where something like this is done?
