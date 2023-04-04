From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy: init at 2.81.1
Date: Tue, 04 Apr 2023 00:26:47 +0000
Message-ID: <222633.c1495169814@nixpkgs.nixlore.dev>
In-Reply-To: <222633@nixpkgs.nixlore.dev>
References: <222633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222633#issuecomment-1495169814
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The assets are on a different licence Creative Commons BY-NC-SA 3.0 https://docs.google.com/document/d/1YUuqgyaE0hkJ11O-bzf83D6BQ6QeIrc2tQlYrg90IlE/edit which seems ok to redistribute. I am not sure how to best encode this information soon (the matrix chat could help), I think I would set both licenses in the meta field, you can grep nixpkgs for `license = [` and you will find several packages with several licenses.

Ah, good catch. I looked up the license in `lib/licenses.nix` and I think I have it:

```
license = [ licenses.gpl3 licenses.cc-by-nc-sa-30 ];
```
