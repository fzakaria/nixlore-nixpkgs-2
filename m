From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sat, 23 Jan 2021 22:45:51 +0000
Message-ID: <100655.c766194203@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-766194203
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what i'm testing is cherry-picking your changes onto my personal nixpkgs fork. furthermore, steamvr has nothing to do with pressure-vessel or proton so changes affecting those shouldn't have any impact. i'm currently bisecting and i can tell it's either `graphics drivers: Add missing symlink` and `build-env: Add option to remove outside refs` that broke it.
