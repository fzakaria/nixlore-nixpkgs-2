From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] leanify: init at unstable-2022-12-04
Date: Mon, 27 Mar 2023 18:26:58 +0000
Message-ID: <223300.c1485657223@nixpkgs.nixlore.dev>
In-Reply-To: <223300@nixpkgs.nixlore.dev>
References: <223300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223300#issuecomment-1485657223
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This usually means that you are building with `-flto`. Removing it should help.
