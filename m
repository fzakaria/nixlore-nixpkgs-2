From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Tue, 16 Mar 2021 18:31:09 +0000
Message-ID: <116074.c800507114@nixpkgs.nixlore.dev>
In-Reply-To: <116074@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#issuecomment-800507114
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is ready now (except for squashing all the fixups). A summary of changes made since opening the PR:

- Added a basic NixOS test which makes sure logging in as the admin user works
- Added an update script which also prints a diff of files used for the module
- Wrote a NixOS manual entry
- Switched off `DynamicUser`, which was necessary to let nginx access persistent state
- Support ACME
- Optimize the nginx config
- Fix building `v8` and the `mini_suffix` gem on `aarch64`

..and other small fixes.
