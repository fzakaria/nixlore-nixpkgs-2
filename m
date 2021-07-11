From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Patch `strip` performance regression
Date: Sun, 11 Jul 2021 12:49:08 +0000
Message-ID: <129900.c877794173@nixpkgs.nixlore.dev>
In-Reply-To: <129900@nixpkgs.nixlore.dev>
References: <129900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129900#issuecomment-877794173
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know... maybe we could update to 2.35.2 at least (tagged this January). Historically we've had multiple hard issues from early binutils updates; I assume that's why it tends to lag behind now.

I have no opinion on it -- I suspected something like that, hence picking the patch as opposed to hopefully waiting for a fast 2.37 adoption and having `strip` slow down CI and users compiling for months until when that lands.
