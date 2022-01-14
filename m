From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: Fix #154775, add test
Date: Fri, 14 Jan 2022 18:24:26 +0000
Message-ID: <154791.c1013355407@nixpkgs.nixlore.dev>
In-Reply-To: <154791@nixpkgs.nixlore.dev>
References: <154791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154791#issuecomment-1013355407
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CRTified good point, i didn't think about the mutable case. That could be addressed with a later yaml merge,  but that's a bit overengineerred and the yaml check wouldn't work.

---

@lunik1 probably version 10 schema would be better, since there's an older version of adguard on other release channels.
