From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libnitrokey: init at 3.8
Date: Mon, 27 Mar 2023 11:29:17 +0000
Message-ID: <223242.r1358910764@nixpkgs.nixlore.dev>
In-Reply-To: <223242@nixpkgs.nixlore.dev>
References: <223242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223242#pullrequestreview-1358910764
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please move `cppcodec` to the top-level so that everyone can depend on it. Other than this, LGTM. Tested nitrokey-app (not on real HW yet).
