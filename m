From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mastodon-init-db.service fails with glibc 2.34
Date: Thu, 07 Apr 2022 09:11:07 +0000
Message-ID: <167433.c1091391325@nixpkgs.nixlore.dev>
In-Reply-To: <167433@nixpkgs.nixlore.dev>
References: <167433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167433#issuecomment-1091391325
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glibc 2.33 and 2.34 libraries conflict with each other. 
I was able to update my system. Mastodon works.
But nginx unit service stopped normal working normally with jemalloc memory allocator.
