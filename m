From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam beta client can't find gsettings schemas
Date: Sat, 06 May 2023 13:53:37 +0000
Message-ID: <230246.c1537147204@nixpkgs.nixlore.dev>
In-Reply-To: <230246@nixpkgs.nixlore.dev>
References: <230246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230246#issuecomment-1537147204
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 affected by this.

Edit: this results when you participate in Steam-beta. This is from recent update - however **recent major update worked perfectly** (new sleeker interface and all that), breakage appeared around 24 hours ago and it was pulled by Steam.   This breaks for all users in system.

Removing beta flag (as in McDread solution above) works, causing Steam to downgrade. Upgrading into Steam-Beta after this will cause Steam to break again.
