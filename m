From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] element-*: 1.9.2 -> 1.9.7
Date: Mon, 13 Dec 2021 19:58:21 +0000
Message-ID: <150589.c992832683@nixpkgs.nixlore.dev>
In-Reply-To: <150589@nixpkgs.nixlore.dev>
References: <150589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150589#issuecomment-992832683
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here I got version reported 1.9.2 for element-desktop.

`version` and `rev` are inherited from pinData in newer nixpkgs revisions. In 21.05 these should be bumped manually or also inherited from pinData.
