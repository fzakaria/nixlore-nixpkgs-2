From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesign_allocate: use absolute path
Date: Sun, 16 Jul 2023 23:52:43 +0000
Message-ID: <238323.r1531820300@nixpkgs.nixlore.dev>
In-Reply-To: <238323@nixpkgs.nixlore.dev>
References: <238323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238323#pullrequestreview-1531820300
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The stdenv changes lgtm. postLinkSignHook probably should be included in the assertions, but it’s not a big deal if it’s not (because sigtool is already included).

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
