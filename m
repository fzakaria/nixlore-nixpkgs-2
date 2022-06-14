From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: Drop python3Minimal
Date: Tue, 14 Jun 2022 10:26:20 +0000
Message-ID: <177541.c1155002153@nixpkgs.nixlore.dev>
In-Reply-To: <177541@nixpkgs.nixlore.dev>
References: <177541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177541#issuecomment-1155002153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also a bit confused about the hash thing... as "infinite recursion" hints at eval-time cycle, and hashes shouldn't matter for that AFAIK.

The infinite recursion previously occured when updating the hash for the mailcap source.
