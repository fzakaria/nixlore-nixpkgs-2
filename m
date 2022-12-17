From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Increase number of retries in testing
Date: Sat, 17 Dec 2022 21:20:46 +0000
Message-ID: <205983.c1356474659@nixpkgs.nixlore.dev>
In-Reply-To: <205983@nixpkgs.nixlore.dev>
References: <205983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205983#issuecomment-1356474659
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set the timeout to 30 minutes and created a helper class for managing the backoff, sleeping + eventual failure.
