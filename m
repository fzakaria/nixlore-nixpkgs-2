From: "teor2345" <teor2345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.4.2 -> 5.7.0
Date: Wed, 28 Jun 2023 00:19:37 +0000
Message-ID: <229810.c1610396000@nixpkgs.nixlore.dev>
In-Reply-To: <229810@nixpkgs.nixlore.dev>
References: <229810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229810#issuecomment-1610396000
X-GitHub-Login: teor2345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version of `zcashd` is 5.6.1:
https://github.com/zcash/zcash/releases/tag/v5.6.1

Version 5.6.0 had a significant bug and the developers have told users to avoid running it. (It corrupts some data, which can be repaired by 5.6.1 on startup. But that takes time.)

Edit: I see you found out already!
