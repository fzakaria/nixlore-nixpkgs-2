From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk8: fix hashes & include script to generate them
Date: Sun, 15 Nov 2020 11:50:10 +0000
Message-ID: <103171.c727557525@nixpkgs.nixlore.dev>
In-Reply-To: <103171@nixpkgs.nixlore.dev>
References: <103171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103171#issuecomment-727557525
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the tarballs returned from https://hg.openjdk.java.net change all the time so these hashes are not stable. We need to find a source that returns stable tarballs.
