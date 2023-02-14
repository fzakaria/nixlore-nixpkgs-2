From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: fix build
Date: Tue, 14 Feb 2023 21:44:39 +0000
Message-ID: <216344.c1430417069@nixpkgs.nixlore.dev>
In-Reply-To: <216344@nixpkgs.nixlore.dev>
References: <216344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216344#issuecomment-1430417069
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes me realise my upstream patch is a little wrong.  An option about installing examples shouldn't actually affect whether the /etc directory is created.  I'll send a fix for that when I can.
