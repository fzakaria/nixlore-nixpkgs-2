From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: use makeOverridable for buildImage family of functions
Date: Wed, 11 Jan 2023 22:42:38 +0000
Message-ID: <208944.c1379577478@nixpkgs.nixlore.dev>
In-Reply-To: <208944@nixpkgs.nixlore.dev>
References: <208944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208944#issuecomment-1379577478
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't do it on `buildImageWithNixDB` et al because it just passes the call straight through to `buildImage` which will have its own `.override` which is probably more useful.
