From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Mon, 15 Nov 2021 23:37:18 +0000
Message-ID: <145382.c969439486@nixpkgs.nixlore.dev>
In-Reply-To: <145382@nixpkgs.nixlore.dev>
References: <145382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145382#issuecomment-969439486
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alias sounds good. I have a small concern about potential collisions on the aliased name: they won't be caught by our `collisions.json`. On the other hand, this is kind of true for a lot of attributes in the `gnomeExtensions` set so it wouldn't make things worse.
