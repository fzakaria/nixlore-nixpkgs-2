From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/md-to-db.sh: handle path to nixpkgs with spaces
Date: Sun, 10 Oct 2021 10:00:16 +0000
Message-ID: <141121.c939445677@nixpkgs.nixlore.dev>
In-Reply-To: <141121@nixpkgs.nixlore.dev>
References: <141121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141121#issuecomment-939445677
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right. Thanks for noticing. To be fair though, in my testing it did totally work without this change, the script just created a new empty directory outside of nixpkgs where it shouldn't have.
